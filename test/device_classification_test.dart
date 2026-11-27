import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:elrs_mobile/src/core/networking/connection_repository.dart';
import 'package:elrs_mobile/src/core/networking/connectivity_service.dart';
import 'package:elrs_mobile/src/core/networking/discovery_service.dart';
import 'package:elrs_mobile/src/core/storage/persistence_service.dart';
import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/config/services/device_config_service.dart';
import 'package:elrs_mobile/src/features/config/state/connected_backpack_provider.dart';
import 'package:elrs_mobile/src/features/flashing/state/flashing_provider.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Map<String, dynamic> _fixture(String name) =>
    jsonDecode(File('test/fixtures/config/$name.json').readAsStringSync())
        as Map<String, dynamic>;

/// Serves `/config` and `/target` per host. A host or path with no entry
/// behaves like an unreachable device.
class _FakeDevices implements HttpClientAdapter {
  /// host -> path -> JSON body, or an int HTTP status for an error reply.
  final Map<String, Map<String, Object>> hosts = {};
  final requests = <String>[];

  /// host -> completer holding that host's `/config` reply until completed.
  final Map<String, Completer<void>> gates = {};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add('${options.uri.host}${options.uri.path}');
    await gates[options.uri.host]?.future;
    final reply = hosts[options.uri.host]?[options.uri.path];
    if (reply == null) {
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
      );
    }
    if (reply is int) {
      return ResponseBody.fromString('', reply);
    }
    return ResponseBody.fromString(
      jsonEncode(reply),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio _dioFor(_FakeDevices devices) => Dio()..httpClientAdapter = devices;

void main() {
  group('DeviceConfigService.identifyDevice', () {
    late _FakeDevices devices;
    late DeviceConfigService service;

    setUp(() {
      devices = _FakeDevices();
      service = DeviceConfigService(_dioFor(devices));
    });

    for (final name in ['rx_3x', 'tx_4x', 'rx_4x_failure_state']) {
      test('$name classifies as RX/TX identical to fetchConfig', () async {
        devices.hosts['dev'] = {'/config': _fixture(name)};
        final expected = await service.fetchConfig('dev');

        final identity = await service.identifyDevice('dev');

        expect(identity, isA<RxTxDevice>());
        expect((identity as RxTxDevice).config, expected);
      });
    }

    test(
      'legacy firmware (no /config) falls back to /target as RX/TX',
      () async {
        devices.hosts['dev'] = {
          '/config': 404,
          '/target': _fixture('legacy_target'),
        };
        final expected = await service.fetchConfig('dev');

        final identity = await service.identifyDevice('dev');

        expect(identity, isA<RxTxDevice>());
        expect((identity as RxTxDevice).config, expected);
        expect(
          identity.config.effectiveProductName,
          'HappyModel EP2 2.4GHz RX',
        );
      },
    );

    for (final name in ['backpack_1_5_ap', 'backpack_1_5_sta']) {
      test(
        '$name classifies as a backpack from the /config signature',
        () async {
          devices.hosts['dev'] = {'/config': _fixture(name)};

          final identity = await service.identifyDevice('dev');

          expect(identity, isA<BackpackDevice>());
          final backpack = (identity as BackpackDevice).identity;
          expect(backpack.ip, 'dev');
          expect(backpack.kind, isNull);
          expect(backpack.productName, 'RadioMaster Boxer TX Backpack');
          expect(backpack.source, DeviceIdentitySource.http);
        },
      );
    }

    test('TXT backpack type wins over an RX-shaped /config', () async {
      devices.hosts['dev'] = {'/config': _fixture('rx_3x')};

      final identity = await service.identifyDevice(
        'dev',
        record: const MdnsDeviceRecord(
          kind: DeviceKind.txBackpack,
          target: 'ESP_TX_Backpack',
          version: '1.5.9',
        ),
      );

      final backpack = (identity as BackpackDevice).identity;
      expect(backpack.kind, DeviceKind.txBackpack);
      expect(backpack.target, 'ESP_TX_Backpack');
      expect(backpack.version, '1.5.9');
      expect(backpack.source, DeviceIdentitySource.mdns);
      expect(backpack.productName, isNull);
    });

    test('TXT rx/tx type wins over a backpack-shaped /config', () async {
      devices.hosts['dev'] = {'/config': _fixture('backpack_1_5_sta')};

      final identity = await service.identifyDevice(
        'dev',
        record: const MdnsDeviceRecord(kind: DeviceKind.rxTx),
      );

      expect(identity, isA<RxTxDevice>());
    });

    test(
      'a TXT backpack still classifies when /config is unreachable',
      () async {
        final identity = await service.identifyDevice(
          'dev',
          record: const MdnsDeviceRecord(
            kind: DeviceKind.vrxBackpack,
            product: 'Goggles VRX',
          ),
        );

        final backpack = (identity as BackpackDevice).identity;
        expect(backpack.kind, DeviceKind.vrxBackpack);
        expect(backpack.productName, 'Goggles VRX');
      },
    );

    test('a TXT backpack takes its product name from /config', () async {
      devices.hosts['dev'] = {'/config': _fixture('backpack_1_5_ap')};

      final identity = await service.identifyDevice(
        'dev',
        record: const MdnsDeviceRecord(kind: DeviceKind.txBackpack),
      );

      expect(
        (identity as BackpackDevice).identity.productName,
        'RadioMaster Boxer TX Backpack',
      );
    });

    test('an unreachable untyped device throws', () async {
      expect(service.identifyDevice('dev'), throwsA(isA<Exception>()));
    });
  });

  group('ConfigViewModel classification', () {
    late _FakeDevices devices;
    late _FakeDiscovery discovery;
    late ProviderContainer container;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      devices = _FakeDevices()
        ..hosts['192.168.4.1'] = {'/config': _fixture('backpack_1_5_ap')}
        ..hosts['192.168.4.2'] = {'/config': _fixture('tx_4x')};
      discovery = _FakeDiscovery();
      container = ProviderContainer(
        overrides: [
          persistenceServiceProvider.overrideWith(
            (ref) async =>
                PersistenceService(prefs, const FlutterSecureStorage()),
          ),
          discoveryServiceProvider.overrideWithValue(discovery),
          connectivityServiceProvider.overrideWith(_FakeConnectivity.new),
          deviceConfigServiceProvider.overrideWithValue(
            DeviceConfigService(_dioFor(devices)),
          ),
        ],
      );
      addTearDown(container.dispose);
      container.listen(configViewModelProvider, (_, _) {});
      await container.read(configViewModelProvider.future);
    });

    Future<void> until(bool Function() condition) async {
      for (var i = 0; i < 100 && !condition(); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(condition(), isTrue, reason: 'condition not reached in time');
    }

    BackpackIdentity? backpack() => container.read(connectedBackpackProvider);
    RuntimeConfig? rxTx() => container.read(configViewModelProvider).value;

    test(
      'a backpack fills its own slot and leaves RX/TX state empty',
      () async {
        discovery.backpacks.add('192.168.4.1');
        await until(() => backpack() != null);

        expect(backpack()!.ip, '192.168.4.1');
        expect(backpack()!.productName, 'RadioMaster Boxer TX Backpack');
        expect(rxTx(), isNull);
        expect(container.read(targetIpProvider), '192.168.4.1');
      },
    );

    test('a typed backpack record is classified from mDNS', () async {
      discovery.records['192.168.4.1'] = const MdnsDeviceRecord(
        kind: DeviceKind.txBackpack,
        version: '1.5.9',
      );
      discovery.backpacks.add('192.168.4.1');
      await until(() => backpack() != null);

      expect(backpack()!.kind, DeviceKind.txBackpack);
      expect(backpack()!.source, DeviceIdentitySource.mdns);
    });

    test(
      'RX/TX discovery behaves as before and never sets a backpack',
      () async {
        discovery.targets.add('192.168.4.2');
        await until(() => rxTx() != null);

        expect(rxTx()!.activeIp, '192.168.4.2');
        expect(backpack(), isNull);
        expect(container.read(targetIpProvider), '192.168.4.2');
      },
    );

    test('a backpack is ignored while an RX/TX is connected', () async {
      discovery.targets.add('192.168.4.2');
      await until(() => rxTx() != null);

      discovery.backpacks.add('192.168.4.1');
      await Future<void>.delayed(const Duration(milliseconds: 100));

      expect(backpack(), isNull);
      expect(rxTx()!.activeIp, '192.168.4.2');
      expect(container.read(targetIpProvider), '192.168.4.2');
    });

    for (final backpackResolvesLast in [true, false]) {
      test(
        'an RX/TX and a backpack found in the same pass leave the RX/TX '
        'connected (backpack resolves ${backpackResolvesLast ? 'last' : 'first'})',
        () async {
          discovery.records['192.168.4.1'] = const MdnsDeviceRecord(
            kind: DeviceKind.txBackpack,
          );
          final rxTxGate = devices.gates['192.168.4.2'] = Completer<void>();
          final backpackGate = devices.gates['192.168.4.1'] = Completer<void>();

          discovery.targets.add('192.168.4.2');
          discovery.backpacks.add('192.168.4.1');
          await until(
            () =>
                devices.requests.contains('192.168.4.2/config') &&
                devices.requests.contains('192.168.4.1/config'),
          );

          final (first, second) = backpackResolvesLast
              ? (rxTxGate, backpackGate)
              : (backpackGate, rxTxGate);
          first.complete();
          await Future<void>.delayed(const Duration(milliseconds: 50));
          second.complete();
          await until(() => rxTx() != null);
          await Future<void>.delayed(const Duration(milliseconds: 50));

          expect(rxTx()!.activeIp, '192.168.4.2');
          expect(backpack(), isNull);
          expect(container.read(targetIpProvider), '192.168.4.2');
        },
      );
    }

    test('an RX/TX found later replaces the backpack', () async {
      discovery.backpacks.add('192.168.4.1');
      await until(() => backpack() != null);

      discovery.targets.add('192.168.4.2');
      await until(() => rxTx() != null);

      expect(backpack(), isNull);
      expect(container.read(targetIpProvider), '192.168.4.2');
    });

    test('a manual backpack IP replaces a connected RX/TX', () async {
      discovery.targets.add('192.168.4.2');
      await until(() => rxTx() != null);

      await container
          .read(configViewModelProvider.notifier)
          .setManualIp('192.168.4.1');

      final state = container.read(configViewModelProvider);
      expect(state.isLoading, isFalse);
      expect(state.hasError, isFalse);
      expect(rxTx(), isNull);
      expect(backpack()?.ip, '192.168.4.1');
      expect(container.read(targetIpProvider), '192.168.4.1');
    });

    test('an unreachable manual IP ends in error, not loading', () async {
      discovery.targets.add('192.168.4.2');
      await until(() => rxTx() != null);

      await container
          .read(configViewModelProvider.notifier)
          .setManualIp('192.168.4.9');

      final state = container.read(configViewModelProvider);
      expect(state.isLoading, isFalse);
      expect(state.hasError, isTrue);
    });

    test('a discovered RX/TX that fails classification leaves a connected '
        'backpack untouched', () async {
      discovery.backpacks.add('192.168.4.1');
      await until(() => backpack() != null);

      discovery.targets.add('192.168.4.9');
      await until(() => devices.requests.contains('192.168.4.9/config'));
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final state = container.read(configViewModelProvider);
      expect(state.hasError, isFalse);
      expect(backpack()?.ip, '192.168.4.1');
      expect(container.read(targetIpProvider), '192.168.4.1');
    });

    test('the end of a flash clears the backpack slot', () async {
      discovery.backpacks.add('192.168.4.1');
      await until(() => backpack() != null);

      container.read(isFlashingProvider.notifier).setFlashing(true);
      expect(backpack(), isNotNull);
      container.read(isFlashingProvider.notifier).setFlashing(false);

      expect(backpack(), isNull);
      expect(rxTx(), isNull);
    });

    test('the end of a flash clears RX/TX state', () async {
      discovery.targets.add('192.168.4.2');
      await until(() => rxTx() != null);

      container.read(isFlashingProvider.notifier).setFlashing(true);
      container.read(isFlashingProvider.notifier).setFlashing(false);

      expect(rxTx(), isNull);
    });

    test('a lost heartbeat clears the backpack slot and resumes discovery', () {
      fakeAsync((async) {
        late ProviderContainer fake;
        final fakeDevices = _FakeDevices()
          ..hosts['192.168.4.1'] = {'/config': _fixture('backpack_1_5_ap')};
        final fakeDiscovery = _FakeDiscovery();
        SharedPreferences.setMockInitialValues({});
        SharedPreferences.getInstance().then((prefs) {
          fake = ProviderContainer(
            overrides: [
              persistenceServiceProvider.overrideWith(
                (ref) async =>
                    PersistenceService(prefs, const FlutterSecureStorage()),
              ),
              discoveryServiceProvider.overrideWithValue(fakeDiscovery),
              connectivityServiceProvider.overrideWith(_FakeConnectivity.new),
              deviceConfigServiceProvider.overrideWithValue(
                DeviceConfigService(_dioFor(fakeDevices)),
              ),
            ],
          );
          fake.listen(configViewModelProvider, (_, _) {});
        });
        async.flushMicrotasks();

        fakeDiscovery.backpacks.add('192.168.4.1');
        async.elapse(const Duration(seconds: 1));
        expect(fake.read(connectedBackpackProvider), isNotNull);

        fakeDevices.hosts.clear();
        async.elapse(const Duration(seconds: 45));

        expect(fake.read(connectedBackpackProvider), isNull);
        expect(fake.read(configViewModelProvider).value, isNull);
        fake.dispose();
      });
    });

    test(
      'the discovery poller stays stopped while only a backpack is live',
      () {
        fakeAsync((async) {
          late ProviderContainer fake;
          final fakeDevices = _FakeDevices()
            ..hosts['192.168.4.1'] = {'/config': _fixture('backpack_1_5_ap')};
          final fakeDiscovery = _FakeDiscovery();
          SharedPreferences.setMockInitialValues({});
          SharedPreferences.getInstance().then((prefs) {
            fake = ProviderContainer(
              overrides: [
                persistenceServiceProvider.overrideWith(
                  (ref) async =>
                      PersistenceService(prefs, const FlutterSecureStorage()),
                ),
                discoveryServiceProvider.overrideWithValue(fakeDiscovery),
                connectivityServiceProvider.overrideWith(_FakeConnectivity.new),
                deviceConfigServiceProvider.overrideWithValue(
                  DeviceConfigService(_dioFor(fakeDevices)),
                ),
              ],
            );
            fake.listen(configViewModelProvider, (_, _) {});
          });
          async.flushMicrotasks();

          fakeDiscovery.backpacks.add('192.168.4.1');
          async.elapse(const Duration(seconds: 1));
          expect(fake.read(connectedBackpackProvider), isNotNull);

          fake.read(configViewModelProvider.notifier).restartDiscovery();
          async.elapse(const Duration(seconds: 1));
          final probesAfterRestart = fakeDevices.requests.length;
          expect(probesAfterRestart, greaterThan(0));

          async.elapse(const Duration(seconds: 9));

          expect(fakeDevices.requests, hasLength(probesAfterRestart));
          fake.dispose();
        });
      },
    );

    test('disposing the view model clears the backpack slot', () async {
      discovery.backpacks.add('192.168.4.1');
      await until(() => backpack() != null);

      container.invalidate(configViewModelProvider);
      await container.pump();

      expect(backpack(), isNull);
    });
  });
}

class _FakeDiscovery extends DiscoveryService {
  final targets = StreamController<String?>.broadcast(sync: true);
  final backpacks = StreamController<String?>.broadcast(sync: true);
  final records = <String, MdnsDeviceRecord>{};

  @override
  Stream<String?> get targetIpStream => targets.stream;

  @override
  Stream<String?> get backpackStream => backpacks.stream;

  @override
  MdnsDeviceRecord? recordFor(String host) => records[host];

  @override
  Future<void> startScan() async {}

  @override
  Future<void> restartScan() async {}

  @override
  void resetFoundState() {}
}

class _FakeConnectivity extends ConnectivityService {
  @override
  Stream<List<ConnectivityResult>> build() => const Stream.empty();

  @override
  Future<void> ensureBound() async {}
}
