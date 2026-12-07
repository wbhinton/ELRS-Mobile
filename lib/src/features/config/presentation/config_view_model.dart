import 'dart:async';

import 'package:dio/dio.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/networking/connection_repository.dart';
import '../../../core/networking/device_dio.dart';
import '../../../core/networking/connectivity_service.dart';
import '../../../core/networking/discovery_service.dart';
import '../../../core/storage/persistence_service.dart';
import '../../flashing/state/flashing_provider.dart';
import '../domain/device_identity.dart';
import '../domain/runtime_config_model.dart';
import '../services/device_config_service.dart';
import '../state/connected_backpack_provider.dart';

part 'config_view_model.g.dart';

@riverpod
DeviceConfigService deviceConfigService(Ref ref) {
  final dio = ref.watch(localDioProvider);
  return DeviceConfigService(dio);
}

@riverpod
class ConfigViewModel extends _$ConfigViewModel {
  // ── Timers ──────────────────────────────────────────────────────────────────
  /// Low-frequency keepalive timer, runs only while a device is connected.
  Timer? _heartbeatTimer;

  /// Aggressive pre-connection poller (3s). Probes static fallback addresses
  /// (10.0.0.1, .local hostnames) until a device is found, then stops.
  Timer? _discoveryPollTimer;

  // ── Subscriptions & state ────────────────────────────────────────────────────
  StreamSubscription? _discoverySub;
  StreamSubscription? _backpackSub;
  String? _connectedIp; // confirmed live IP we are currently heartbeating
  String? _manualIp;
  String? _probeIp; // IP currently being probed (for UI diagnostics)

  int _missedHeartbeats = 0;
  bool _isHeartbeating = false;

  /// True during the grace window immediately after a successful flash.
  /// Prevents the missed-heartbeat counter from triggering a premature
  /// "disconnected" state while the device is rebooting (~60 seconds).
  bool _inPostFlashGrace = false;

  CancelToken? _heartbeatCancelToken;

  static const int _maxMissedHeartbeats = 3;
  static const Duration _discoveryPollInterval = Duration(seconds: 3);

  /// How long to hold "connecting" state after a flash before giving up.
  /// The ELRS device takes ~60 seconds to re-enter Wi-Fi mode after a flash,
  /// so 75 seconds provides a comfortable buffer.
  static const Duration _postFlashGraceDuration = Duration(seconds: 75);

  static final _log = Logger('ConfigViewModel');

  /// True while an RX/TX config is loaded or a Backpack is connected. Either
  /// one stops the discovery poller and keeps the heartbeat running.
  bool get _hasLiveDevice =>
      state.value != null || ref.read(connectedBackpackProvider) != null;

  @override
  FutureOr<RuntimeConfig?> build() async {
    final connectedBackpack = ref.read(connectedBackpackProvider.notifier);
    ref.onDispose(() {
      _heartbeatTimer?.cancel();
      _discoveryPollTimer?.cancel();
      _discoverySub?.cancel();
      _backpackSub?.cancel();
      // Riverpod forbids modifying other providers inside a dispose callback.
      scheduleMicrotask(connectedBackpack.clear);
    });

    // Load manual IP override from persistent storage
    final storage = await ref.read(persistenceServiceProvider.future);
    _manualIp = storage.loadManualIp();

    // ── mDNS: event-driven, always running ──────────────────────────────────
    // nsd opens a multicast DNS socket and passively listens. When the ELRS
    // device advertises its _http._tcp record, this fires within 1–3 seconds
    // with no timer required on our end.
    final discoveryService = ref.read(discoveryServiceProvider);
    discoveryService.startScan();

    _discoverySub = discoveryService.targetIpStream.listen((ip) {
      if (ip != null) {
        _onDeviceFound(ip); // fast path — no poll timer delay
      }
    });

    _backpackSub = discoveryService.backpackStream.listen((ip) {
      if (ip != null) _onBackpackAdvertised(ip);
    });

    // ── Flash state transitions ───────────────────────────────────────────────
    ref.listen(isFlashingProvider, (previous, next) {
      if (next == true) {
        // Silence all probing while the binary is uploading to prevent
        // socket contention on the device's Wi-Fi stack.
        _log.info(
          'Flashing started — silencing heartbeat and discovery timers.',
        );
        _heartbeatCancelToken?.cancel('Flashing started');
        _heartbeatCancelToken = null;
        _heartbeatTimer?.cancel();
        _discoveryPollTimer?.cancel();
      } else if (previous == true && next == false) {
        // Flash succeeded — device will now reboot and be unreachable for
        // ~60 seconds. Clear stale config immediately, enter grace period,
        // and start aggressive discovery so we reconnect the instant the
        // device comes back online.
        _log.info(
          'Flash complete — clearing config and entering '
          '${_postFlashGraceDuration.inSeconds}s post-flash grace period.',
        );
        _inPostFlashGrace = true;
        state = const AsyncValue.data(null);
        ref.read(connectedBackpackProvider.notifier).clear();
        _connectedIp = null;
        ref.read(discoveryServiceProvider).resetFoundState();
        _startDiscoveryPoller();

        // Auto-expire the grace period if the device never comes back.
        Future.delayed(_postFlashGraceDuration, () {
          if (_inPostFlashGrace) {
            _inPostFlashGrace = false;
            _log.info(
              'Post-flash grace period expired — device did not reconnect.',
            );
          }
        });
      }
    });

    // ── Connectivity: proactive reconnection ──────────────────────────────────
    // Listen for Wi-Fi changes and proactively trigger a heartbeat to verify
    // the path. This eliminates the "Ghost Connection" by forcing a check
    // immediately when the phone switches networks.
    ref.listen(connectivityServiceProvider, (previous, next) {
      if (ref.read(isFlashingProvider)) return;

      // Clear the stale IP state so the Firmware Manager knows we disconnected from the RX
      ref.invalidate(targetIpProvider);

      _log.info('Connectivity change detected — proactively verifying path.');

      // If we are currently "connected", verify the device is still reachable
      // on the new network interface.
      if (state.value != null || _connectedIp != null) {
        _performHeartbeat();
      }
    });

    // ── Startup: begin pre-connection discovery ───────────────────────────────
    _startDiscoveryPoller();

    return null;
  }

  String? get manualIp => _manualIp;
  String? get probeIp => _probeIp;

  Future<void> setManualIp(String ip) async {
    _manualIp = ip;
    final storage = await ref.read(persistenceServiceProvider.future);
    if (!ref.mounted) return;
    await storage.saveManualIp(ip);

    if (!ref.mounted) return;
    state = const AsyncValue.loading();
    await _identifyAndApply(ip, manual: true);
  }

  // ── Discovery: pre-connection phase ─────────────────────────────────────────

  /// Restarts the full pre-connection discovery flow.
  ///
  /// Called by the UI "Retry" button. Resets the mDNS found-state so the nsd
  /// listener can fire again on the next device advertisement, then restarts
  /// the aggressive 3-second poller for static fallback addresses.
  /// Identical to cold-start discovery behavior.
  void restartDiscovery() {
    _log.info('Manual retry requested — restarting discovery.');

    // Ensure we are bound to WiFi (important for AP mode static probing)
    ref.read(connectivityServiceProvider.notifier).ensureBound();

    ref.read(discoveryServiceProvider).restartScan();
    _heartbeatTimer?.cancel();
    _startDiscoveryPoller();
  }

  /// Starts the aggressive pre-connection discovery poller (3-second interval).
  ///
  /// Probes static fallback addresses in parallel via [_probeFallbackAddresses].
  /// Also fires immediately on start so first contact happens within milliseconds,
  /// not after the first 3-second tick.
  ///
  /// The poller cancels itself once [state.value] is non-null (connected), and
  /// is restarted when the device disconnects or the app re-enters the
  /// pre-connection phase after a flash.
  void _startDiscoveryPoller() {
    _discoveryPollTimer?.cancel();
    _probeFallbackAddresses(); // probe immediately, don't wait for first tick
    _discoveryPollTimer = Timer.periodic(_discoveryPollInterval, (_) {
      if (ref.read(isFlashingProvider)) return;
      if (_hasLiveDevice) {
        // Already connected — poller's job is done.
        _discoveryPollTimer?.cancel();
        return;
      }
      _probeFallbackAddresses();
    });
  }

  /// Probes [elrs_rx.local], [elrs_tx.local], [10.0.0.1], and [_manualIp]
  /// (if set). The first address to respond triggers [_onDeviceFound].
  /// mDNS-discovered IPs are handled by the stream listener, not this method.
  Future<void> _probeFallbackAddresses() async {
    if (_isHeartbeating) return;
    if (ref.read(isFlashingProvider)) return;
    _isHeartbeating = true;
    _heartbeatCancelToken = CancelToken();

    try {
      final ip = await _firstLiveAddress(_fallbackAddresses());
      if (ip == null || !ref.mounted) return;
      // mDNS may have found and identified a device while these probes were
      // in flight. Its identity (type and target from TXT) is at least as
      // good as what an HTTP-only probe yields, and a hostname such as
      // elrs_rx.local can resolve to that same device, so the fallback result
      // must not re-identify it and replace a known Backpack with an
      // unidentified one.
      if (_hasLiveDevice) {
        _log.info(
          'Ignoring fallback hit at $ip: a device is already connected.',
        );
        return;
      }
      await _onDeviceFound(ip);
    } finally {
      _isHeartbeating = false;
    }
  }

  Set<String> _fallbackAddresses() => {
    'elrs_rx.local',
    'elrs_tx.local',
    '10.0.0.1',
    if (_manualIp != null && _manualIp!.isNotEmpty) _manualIp!,
  };

  /// Probes [candidates] in order and returns the first that answers.
  ///
  /// One at a time on purpose: every device request already goes through a
  /// one-at-a-time queue (see `SequentialRequestInterceptor`), so racing them
  /// is no faster, and the losing probes to unreachable addresses would stay
  /// queued after a winner, delaying every request behind them.
  Future<String?> _firstLiveAddress(Iterable<String> candidates) async {
    final service = ref.read(deviceConfigServiceProvider);
    for (final candidate in candidates) {
      if (!ref.mounted || ref.read(isFlashingProvider)) return null;
      _probeIp = candidate;
      final alive = await service.probeDeviceHead(
        candidate,
        cancelToken: _heartbeatCancelToken,
      );
      if (alive) return candidate;
    }
    return null;
  }

  /// A Backpack is accepted only while no RX/TX is connected; an RX/TX found
  /// later replaces it through [_onDeviceFound].
  Future<void> _onBackpackAdvertised(String ip) async {
    if (!ref.mounted) return;
    if (state.value != null) {
      _log.info('Ignoring backpack at $ip: an RX/TX is already connected.');
      return;
    }
    await _onDeviceFound(ip);
  }

  /// Shared success handler invoked by both the mDNS stream listeners and the
  /// fallback discovery poller whenever a live device is confirmed.
  ///
  /// Transitions from pre-connection → post-connection:
  /// - cancels the discovery poller
  /// - classifies the device and loads its config (if not already loaded)
  /// - starts the low-frequency keepalive heartbeat
  Future<void> _onDeviceFound(String ip) async {
    if (!ref.mounted) return;
    _log.info('Device found at $ip — ensuring WiFi bind and identifying.');

    // Ensure we are bound to WiFi so we can actually reach the device (e.g. 10.0.0.1)
    ref.read(connectivityServiceProvider.notifier).ensureBound();

    _probeIp = ip;
    _missedHeartbeats = 0;
    _inPostFlashGrace = false; // exit grace period on successful reconnect
    _discoveryPollTimer?.cancel();

    final alreadyKnownBackpack = ref.read(connectedBackpackProvider)?.ip == ip;
    if (state.value == null && !alreadyKnownBackpack) {
      final accepted = await _identifyAndApply(
        ip,
        cancelToken: _heartbeatCancelToken,
      );
      // A device that lost the RX/TX-over-Backpack race must not become the
      // heartbeat target or touch the connected device's state.
      if (!accepted || !ref.mounted) return;
    }
    _connectedIp = ip;
    _startHeartbeat();
  }

  // ── Heartbeat: post-connection phase ─────────────────────────────────────────

  /// Starts the low-frequency post-connection keepalive (10-second interval).
  ///
  /// Only called after [_onDeviceFound] confirms a connection. Probes the
  /// known-good IP plus redundant fallback addresses for DHCP resilience.
  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _performHeartbeat(),
    );
  }

  /// Post-connection keepalive heartbeat.
  ///
  /// Reads `/config` from [_connectedIp]: one request that both shows the
  /// device is alive and says which device it is. Every ELRS device serves
  /// 10.0.0.1 on its own hotspot, and receivers all answer to `elrs_rx.local`
  /// on home Wi-Fi, so swapping devices looks like the same device unless its
  /// identity is checked; see [_readConnectedDevice].
  ///
  /// If the connected address doesn't answer, the fallback addresses are
  /// probed for DHCP resilience. On 3 consecutive misses, declares the device
  /// lost and restarts the pre-connection discovery poller.
  ///
  /// During [_inPostFlashGrace], missed probes are silently swallowed — the
  /// device is rebooting and will re-advertise via mDNS when ready.
  Future<void> _performHeartbeat() async {
    if (ref.read(isFlashingProvider)) return;
    if (_isHeartbeating) return;
    _isHeartbeating = true;
    _heartbeatCancelToken = CancelToken();

    try {
      // Ensure we are bound to WiFi if we have a connected device
      // This heals the connection handle if a network 'blip' unbound the process.
      if (_connectedIp != null) {
        await ref.read(connectivityServiceProvider.notifier).ensureBound();
      }

      final connected = _connectedIp;
      if (connected != null && await _readConnectedDevice(connected)) {
        _missedHeartbeats = 0;
        return;
      }

      final ip = await _firstLiveAddress(
        _fallbackAddresses().difference({?connected}),
      );
      if (!ref.mounted) return;
      if (ip != null && await _readConnectedDevice(ip)) {
        _missedHeartbeats = 0;
        _connectedIp = ip; // update in case DHCP reassigned the address
        return;
      }

      // During the post-flash grace period the device is rebooting — don't
      // count misses or drop state. The mDNS listener will call _onDeviceFound
      // automatically when the device comes back online.
      if (_inPostFlashGrace) {
        _log.info(
          'Post-flash grace: device rebooting — suppressing miss count.',
        );
        return;
      }

      _missedHeartbeats++;
      if (_missedHeartbeats >= _maxMissedHeartbeats) {
        _log.info(
          'Device lost after $_maxMissedHeartbeats missed heartbeats. '
          'Returning to discovery.',
        );
        ref.invalidate(targetIpProvider);
        if (state.value != null || state.isLoading) {
          state = const AsyncValue.data(null);
        }
        ref.read(connectedBackpackProvider.notifier).clear();
        _connectedIp = null;
        _heartbeatTimer?.cancel();
        ref.read(discoveryServiceProvider).resetFoundState();
        _startDiscoveryPoller(); // back to pre-connection phase
      } else {
        _log.info(
          'Heartbeat missed ($_missedHeartbeats/$_maxMissedHeartbeats). '
          'Preserving last good state.',
        );
      }
    } finally {
      _isHeartbeating = false;
    }
  }

  /// Reads which device is at [ip] for the heartbeat and publishes it when it
  /// changed. Returns whether the device answered.
  ///
  /// The heartbeat speaks for the connected address itself, so whatever now
  /// answers there replaces what was stored, without the RX/TX-over-Backpack
  /// precedence discovery uses:
  /// - an RX/TX replaces a Backpack, and a changed config replaces the stored
  ///   one (another receiver, or settings changed);
  /// - the connected Backpack still answering leaves its mDNS identity alone;
  ///   any other Backpack is identified afresh.
  Future<bool> _readConnectedDevice(String ip) async {
    final service = ref.read(deviceConfigServiceProvider);
    try {
      final identity = await service.identifyDevice(
        ip,
        cancelToken: _heartbeatCancelToken,
        quick: true,
      );
      if (!ref.mounted) return false;
      // Always re-publish the address, even when nothing else changed: a
      // connectivity change clears it (see the connectivity listener), and a
      // device shown with no address makes every request, flashing
      // included, go out without a host.
      ref.read(targetIpProvider.notifier).updateIp(ip);

      switch (identity) {
        case RxTxDevice(:final config):
          final fresh = config.copyWith(activeIp: ip);
          final backpack = ref.read(connectedBackpackProvider);
          if (fresh == state.value && backpack == null) return true;
          final previous =
              state.value?.effectiveProductName ?? backpack?.productName;
          if (previous != null && previous != fresh.effectiveProductName) {
            _log.info(
              'Connected device changed: $previous → '
              '${fresh.effectiveProductName}.',
            );
          }
          ref.read(connectedBackpackProvider.notifier).clear();
          state = AsyncValue.data(fresh);

        case BackpackDevice(identity: final seen):
          final current = ref.read(connectedBackpackProvider);
          if (state.value == null &&
              current != null &&
              current.ip == ip &&
              current.productName == seen.productName) {
            return true;
          }
          // Trust the mDNS record only when it also says Backpack: after a
          // swap at the same address it may still describe the old device.
          final record = ref.read(discoveryServiceProvider).recordFor(ip);
          final fresh = (record?.kind?.isBackpack ?? false)
              ? await service.identifyDevice(
                  ip,
                  record: record,
                  cancelToken: _heartbeatCancelToken,
                )
              : identity;
          if (!ref.mounted) return false;
          if (fresh is! BackpackDevice) return true;
          _log.info(
            'Connected device changed: '
            '${state.value?.effectiveProductName ?? current?.productName ?? 'unknown'}'
            ' → ${fresh.identity.productName ?? 'Backpack'}.',
          );
          ref.read(connectedBackpackProvider.notifier).set(fresh.identity);
          state = const AsyncValue.data(null);
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  // ── Config operations ────────────────────────────────────────────────────────

  /// Classifies the device at [ip] and publishes it: an RX/TX becomes the
  /// [state] config and replaces any Backpack; a Backpack goes to
  /// [connectedBackpackProvider] and leaves [state] at `data(null)`.
  ///
  /// Discovery can classify an RX/TX and a Backpack concurrently, so RX/TX
  /// precedence is re-checked after the await: a Backpack that resolves while
  /// an RX/TX is connected is dropped without touching any shared state, and a
  /// classification failure never disturbs a device that is already connected.
  ///
  /// A [manual] request is an explicit user choice: it skips that precedence
  /// (a Backpack replaces a connected RX/TX), takes over the heartbeat target,
  /// and surfaces a classification failure as [AsyncValue.error].
  ///
  /// Returns false when the device was dropped, true when it was applied or
  /// when classification failed with nothing else connected.
  Future<bool> _identifyAndApply(
    String ip, {
    CancelToken? cancelToken,
    bool manual = false,
  }) async {
    final service = ref.read(deviceConfigServiceProvider);
    try {
      // Ensure we are bound to WiFi
      await ref.read(connectivityServiceProvider.notifier).ensureBound();

      final record = ref.read(discoveryServiceProvider).recordFor(ip);
      final identity = await service.identifyDevice(
        ip,
        record: record,
        cancelToken: cancelToken,
      );
      if (!ref.mounted) return false;

      switch (identity) {
        case RxTxDevice(:final config):
          ref.read(connectedBackpackProvider.notifier).clear();
          ref.read(targetIpProvider.notifier).updateIp(ip);
          state = AsyncValue.data(config.copyWith(activeIp: ip));
        case BackpackDevice(identity: final backpack):
          if (!manual && state.value != null) {
            _log.info(
              'Ignoring backpack at $ip: an RX/TX is already connected.',
            );
            return false;
          }
          ref.read(connectedBackpackProvider.notifier).set(backpack);
          ref.read(targetIpProvider.notifier).updateIp(ip);
          state = const AsyncValue.data(null);
      }
      if (manual) {
        _missedHeartbeats = 0;
        _connectedIp = ip;
        _discoveryPollTimer?.cancel();
        _startHeartbeat();
      }
      return true;
    } catch (e) {
      _log.warning('Failed to identify device at $ip: $e');
      if (!ref.mounted) return false;
      if (!manual && _hasLiveDevice) return false;
      state = AsyncValue.error(e, StackTrace.current);
      return true;
    }
  }

  Future<void> fetchConfig(String ip) async {
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(() async {
      final service = ref.read(deviceConfigServiceProvider);

      // Ensure we are bound to WiFi
      await ref.read(connectivityServiceProvider.notifier).ensureBound();

      final config = await service.fetchConfig(ip);
      ref.read(targetIpProvider.notifier).updateIp(ip);
      return config.copyWith(activeIp: ip);
    });
    if (ref.mounted) {
      state = result;
    }
  }
}
