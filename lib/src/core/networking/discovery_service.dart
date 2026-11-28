// Copyright (C) 2026  Weston Hinton [wbhinton@gmail.com]
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.

import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:logging/logging.dart';
import 'package:nsd/nsd.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'connectivity_service.dart';
import '../../features/config/domain/device_identity.dart';
import '../../features/flashing/state/flashing_provider.dart';
import '../analytics/analytics_service.dart';

part 'discovery_service.g.dart';

@Riverpod(keepAlive: true)
DiscoveryService discoveryService(Ref ref) {
  final service = DiscoveryService(ref);

  // ── Connectivity: proactive discovery ────────────────────────────────────
  // Automatically restart the mDNS scan whenever the network interface changes.
  // This ensures we pick up the device at its new IP (e.g. Home WiFi vs AP)
  // without requiring a manual "Retry" click.
  ref.listen<AsyncValue<List<ConnectivityResult>>>(
    connectivityServiceProvider,
    (previous, next) {
      if (ref.read(isFlashingProvider)) return;

      final prevResults = previous?.value ?? [];
      final nextResults = next.value ?? [];

      final hadWifi = prevResults.contains(ConnectivityResult.wifi);
      final hasWifi = nextResults.contains(ConnectivityResult.wifi);

      // Only act on actual transitions of Wi-Fi state
      if (hasWifi && !hadWifi) {
        service.restartScan();
      } else if (!hasWifi && hadWifi) {
        service.stopScan();
      }
    },
  );

  return service;
}

/// Whether [e] is the OS refusing the mDNS socket because the port is
/// already bound ("Address already in use", errno 48 on iOS, 98 on Android).
/// nsd may surface it as a SocketException or wrapped in a platform error.
@visibleForTesting
bool isSocketInUseError(Object e) {
  final msg = e.toString().toLowerCase();
  return msg.contains('address already in use') ||
      msg.contains('errno = 48') ||
      msg.contains('errno = 98');
}

/// Where a discovered ELRS service is reported.
enum DiscoveryRoute { targetIp, backpack }

/// Only a positively backpack-typed service is diverted to the backpack
/// stream. RX, TX and untyped services keep the original RX/TX routing.
DiscoveryRoute routeDiscoveredService(MdnsDeviceRecord record) {
  return record.kind?.isBackpack == true
      ? DiscoveryRoute.backpack
      : DiscoveryRoute.targetIp;
}

bool _isElrsService(Service service) {
  final name = service.name?.toLowerCase() ?? '';
  return name.contains('elrs') || name.contains('expresslrs');
}

class DiscoveryService {
  final Ref? _ref;
  final _ipController = StreamController<String?>.broadcast();
  final _backpackController = StreamController<String?>.broadcast();
  final Map<String, MdnsDeviceRecord> _records = {};
  bool _hasFoundDevice = false;
  bool _hasFoundBackpack = false;
  static final _log = Logger('DiscoveryService');

  Discovery? _discovery;
  Future<void>? _pendingOperation;

  DiscoveryService([this._ref]);

  Stream<String?> get targetIpStream => _ipController.stream;

  /// First Backpack found per session; `null` when the scan stops.
  Stream<String?> get backpackStream => _backpackController.stream;

  /// What [host] announced over mDNS, or `null` if it was not seen.
  MdnsDeviceRecord? recordFor(String host) => _records[host];
  bool _isScanning = false;

  /// Serializes operations sequentially to prevent concurrent socket binding races
  Future<void> _runOperation(Future<void> Function() operation) async {
    final previousOp = _pendingOperation;
    final completer = Completer<void>();
    _pendingOperation = completer.future;

    try {
      if (previousOp != null) {
        await previousOp;
      }
      await operation();
    } finally {
      completer.complete();
      if (_pendingOperation == completer.future) {
        _pendingOperation = null;
      }
    }
  }

  Future<void> restartScan() {
    return _runOperation(() async {
      _log.info('Restarting discovery scan...');
      await _stopScan();
      await Future.delayed(const Duration(milliseconds: 200));
      await _startScan();
    });
  }

  Future<void> startScan() {
    return _runOperation(() => _startScan());
  }

  Future<void> stopScan() {
    return _runOperation(() => _stopScan());
  }

  Future<void> _startScan() async {
    if (_isScanning || _discovery != null) return;

    // Guard Clause: Only scan if connected to Wi-Fi to prevent cellular socket crashes
    final connectivityAsync = _ref?.read(connectivityServiceProvider);
    final results = connectivityAsync?.value ?? [];
    if (!results.contains(ConnectivityResult.wifi)) {
      _log.warning('Aborting mDNS startup: Device is not on local Wi-Fi.');
      return;
    }

    _isScanning = true;

    _log.info('Discovery Service started (nsd).');

    // The mDNS port can still be held for a moment after the previous
    // session closed (or by another app), so a busy socket is retried a few
    // times before giving up until the next Wi-Fi change or rescan.
    for (var attempt = 1; ; attempt++) {
      try {
        _discovery = await startDiscovery(
          '_http._tcp',
          ipLookupType: IpLookupType.any,
        );
        _discovery?.addListener(() {
          _handleServices(_discovery?.services ?? const []);
        });
        return;
      } catch (e) {
        final inUse = isSocketInUseError(e);
        if (inUse && attempt < _maxStartAttempts) {
          _log.info(
            'mDNS socket busy (attempt $attempt/$_maxStartAttempts); '
            'retrying.',
          );
          await Future.delayed(_startRetryDelay * attempt);
          final results = _ref?.read(connectivityServiceProvider).value ?? [];
          if (_ref != null && !results.contains(ConnectivityResult.wifi)) {
            _isScanning = false;
            return;
          }
          continue;
        }
        // Reset the flag on every failure, or the startScan() guard blocks
        // discovery until the next Wi-Fi change.
        _isScanning = false;
        _log.warning('mDNS scan failed to start: $e');
        _ref?.read(analyticsServiceProvider).trackEvent('mDNS Scan Failed', {
          'errorCode': inUse
              ? 'socket_in_use'
              : e is SocketException
              ? 'socket_error'
              : 'other',
          'attempts': attempt,
          'error': e.toString(),
        });
        return;
      }
    }
  }

  static const _maxStartAttempts = 3;
  static const _startRetryDelay = Duration(milliseconds: 750);

  Future<void> _stopScan() async {
    // Await full teardown of the nsd discovery session before resetting the
    // scanning flag. This prevents restartScan()'s startScan() call from
    // re-entering while the underlying UDP port (5353) is still bound,
    // which would trigger errno = 48 (Address already in use) on iOS/iPadOS.
    if (_discovery != null) {
      try {
        await stopDiscovery(_discovery!);
      } catch (e) {
        _log.warning('Error stopping nsd discovery session: $e');
      } finally {
        _discovery = null;
      }
    }

    // Only mark scanning as stopped after the socket is fully released.
    _isScanning = false;
    _hasFoundDevice = false;
    _hasFoundBackpack = false;
    _records.clear();
    _ipController.add(null);
    _backpackController.add(null);
  }

  /// Records every ELRS service and reports the first RX/TX and the first
  /// Backpack of the session on their own streams.
  @visibleForTesting
  void handleServices(Iterable<Service> services) => _handleServices(services);

  void _handleServices(Iterable<Service> services) {
    for (final service in services) {
      if (!_isElrsService(service)) continue;
      final addresses = service.addresses;
      final host = (addresses != null && addresses.isNotEmpty)
          ? addresses.first.address
          : null;
      if (host == null) continue;

      final record = mdnsDeviceRecordFrom(service);
      _records[host] = record;

      switch (routeDiscoveredService(record)) {
        case DiscoveryRoute.backpack:
          if (_hasFoundBackpack) continue;
          _log.info('ELRS backpack found via nsd at host: $host');
          _hasFoundBackpack = true;
          _backpackController.add(host);
        case DiscoveryRoute.targetIp:
          if (_hasFoundDevice) continue;
          _log.info('ELRS device found via nsd at host: $host');
          _hasFoundDevice = true;
          _ipController.add(host);
      }
    }
  }

  /// Resets the found-device flag so the mDNS listener can fire again
  /// after a device disconnects or reboots — without tearing down the
  /// entire nsd session.
  void resetFoundState() {
    _hasFoundDevice = false;
    _hasFoundBackpack = false;
    _log.info(
      'mDNS found-state reset — listening for new device advertisements.',
    );

    // If we already have active services in the current nsd session, check them
    // immediately to avoid the "ignored cache" issue where the listener doesn't fire.
    final services = _discovery?.services;
    if (services != null && services.isNotEmpty) {
      _handleServices(services);
    }
  }
}
