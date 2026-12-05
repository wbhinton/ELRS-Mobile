import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:elrs_mobile/src/core/analytics/analytics_service.dart';
import 'package:elrs_mobile/src/core/networking/connectivity_service.dart';
import 'package:elrs_mobile/src/core/storage/firmware_cache_service.dart';
import 'package:elrs_mobile/src/core/utils/screen_wakelock.dart';
import 'package:elrs_mobile/src/features/backpack/application/backpack_flash_guards.dart';
import 'package:elrs_mobile/src/features/backpack/domain/backpack_target.dart';
import 'package:elrs_mobile/src/features/backpack/presentation/backpack_flash_controller.dart';
import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/config/state/connected_backpack_provider.dart';
import 'package:elrs_mobile/src/features/flashing/data/device_repository.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_error.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flashing_profile.dart';
import 'package:elrs_mobile/src/features/flashing/state/flashing_provider.dart';
import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:elrs_mobile/src/core/utils/validation_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

const _bindPhrase = 'secretphrase';
const _ssid = 'HomeNetwork';
const _password = 'hunter2hunter2';

const _version = '1.5.9';

const _zorro = {
  'product_name': 'RadioMaster Zorro Backpack',
  'firmware': 'ESP_TX_Backpack',
  'platform': 'esp8285',
  'upload_methods': ['wifi'],
};

const _c3 = {
  'product_name': 'RadioMaster C3 Backpack',
  'firmware': 'C3_TX_Backpack',
  'platform': 'esp32-c3',
  'upload_methods': ['wifi'],
};

const _catalog = {
  'radiomaster': {
    'name': 'RadioMaster',
    'txbp': {'zorro_backpack': _zorro, 'c3_backpack': _c3},
    'vrx': {
      'rapidfire': {
        'product_name': 'RadioMaster VRx',
        'firmware': 'ESP_VRX_Backpack',
        'platform': 'esp8285',
        'upload_methods': ['wifi'],
      },
    },
  },
};

Uint8List _firmware(String platform, {bool valid = true}) {
  final isEsp8285 = platform == 'esp8285';
  final bytes = Uint8List(isEsp8285 ? 0x1100 : 256);
  if (valid) bytes[isEsp8285 ? 0x1000 : 0] = 0xE9;
  return bytes;
}

List<int> _zip({bool validFirmware = true, Map<String, dynamic>? catalog}) {
  final catalogBytes = utf8.encode(jsonEncode(catalog ?? _catalog));
  final archive = Archive()
    ..addFile(
      ArchiveFile(
        'firmware/hardware/targets.json',
        catalogBytes.length,
        catalogBytes,
      ),
    );
  for (final (name, platform) in [
    ('ESP_TX_Backpack', 'esp8285'),
    ('C3_TX_Backpack', 'esp32-c3'),
  ]) {
    final bytes = _firmware(platform, valid: validFirmware);
    archive.addFile(
      ArchiveFile('firmware/$name/firmware.bin', bytes.length, bytes)
        ..compress = false,
    );
  }
  return ZipEncoder().encode(archive)!;
}

class _Settings extends SettingsController {
  _Settings(this.profile);
  final FlashingProfile profile;

  @override
  SettingsState build() =>
      SettingsState(profiles: [profile], activeProfileId: profile.id);

  @override
  Future<void> updateActiveProfile(FlashingProfile updated) async {
    state = state.copyWith(profiles: [updated]);
  }
}

class _NoRxTx extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => null;
}

class _FakeConnectivity extends ConnectivityService {
  int ensureBoundCalls = 0;

  @override
  Stream<List<ConnectivityResult>> build() => const Stream.empty();

  @override
  Future<void> ensureBound() async => ensureBoundCalls++;
}

class _FakeWakelock implements ScreenWakelock {
  final calls = <String>[];

  @override
  Future<void> enable() async => calls.add('enable');

  @override
  Future<void> disable() async => calls.add('disable');
}

class _Event {
  _Event(this.name, this.properties);
  final String name;
  final Map<String, dynamic>? properties;
}

class _FakeAnalytics implements AnalyticsService {
  final events = <_Event>[];

  @override
  Future<void> init() async {}

  @override
  bool get isFirstLaunch => false;

  @override
  Future<void> trackEvent(
    String name, [
    Map<String, dynamic>? properties,
  ]) async => events.add(_Event(name, properties));
}

class _Upload {
  _Upload(this.options, this.body);
  final RequestOptions options;
  final Uint8List body;
}

/// The Backpack on the other end of the hotspot.
class _FakeBackpackAdapter implements HttpClientAdapter {
  _FakeBackpackAdapter(this.respond);

  final FutureOr<ResponseBody> Function(_Upload upload) respond;
  final uploads = <_Upload>[];

  List<String> get paths => [for (final u in uploads) u.options.path];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body = BytesBuilder();
    if (requestStream != null) {
      await for (final chunk in requestStream) {
        body.add(chunk);
      }
    }
    final upload = _Upload(options, body.takeBytes());
    uploads.add(upload);
    return respond(upload);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _reply(String status, {String msg = ''}) =>
    ResponseBody.fromString(
      jsonEncode({'status': status, 'msg': msg}),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );

BackpackIdentity _identity({
  DeviceKind? kind = DeviceKind.txBackpack,
  String? target = 'ESP_TX_Backpack',
  String? productName,
}) => BackpackIdentity(
  ip: '10.0.0.1',
  kind: kind,
  target: target,
  productName: productName,
  source: DeviceIdentitySource.mdns,
);

/// The image the device would receive: the single gzip layer cut out of the
/// multipart body using the declared `X-FileSize`.
Uint8List _gunzipUpload(_Upload upload) {
  final size = int.parse(upload.options.headers['X-FileSize'] as String);
  final start = _indexOfGzipMagic(upload.body);
  return Uint8List.fromList(
    GZipDecoder().decodeBytes(upload.body.sublist(start, start + size)),
  );
}

int _indexOfGzipMagic(Uint8List body) {
  for (var i = 0; i < body.length - 2; i++) {
    if (body[i] == 0x1f && body[i + 1] == 0x8b && body[i + 2] == 0x08) return i;
  }
  throw StateError('no gzip stream in the upload');
}

void main() {
  late Directory docs;
  late FirmwareCacheService cache;
  late _FakeConnectivity connectivity;
  late _FakeWakelock wakelock;
  late _FakeAnalytics analytics;
  late _FakeBackpackAdapter device;

  setUp(() async {
    docs = await Directory.systemTemp.createTemp('backpack_flash_ctrl');
    Directory(p.join(docs.path, 'firmware_cache')).createSync();
    cache = FirmwareCacheService(documentsDir: docs);
    connectivity = _FakeConnectivity();
    wakelock = _FakeWakelock();
    analytics = _FakeAnalytics();
    device = _FakeBackpackAdapter((_) => _reply('ok'));
  });

  tearDown(() => docs.delete(recursive: true));

  void cacheRelease({List<int>? zip}) {
    File(p.join(docs.path, 'firmware_cache', 'backpack_v$_version.zip'))
        .writeAsBytesSync(zip ?? _zip());
  }

  ProviderContainer containerWith({
    BackpackIdentity? backpack,
    bool rxTxConnected = false,
    FlashingProfile profile = const FlashingProfile(
      id: 'p1',
      name: 'Profile',
      bindPhrase: _bindPhrase,
      wifiSsid: _ssid,
      wifiPassword: _password,
      wifiOnInterval: 0,
    ),
  }) {
    final dio = Dio(BaseOptions(baseUrl: 'http://10.0.0.1/'))
      ..httpClientAdapter = device;
    final container = ProviderContainer(
      overrides: [
        firmwareCacheServiceProvider.overrideWithValue(cache),
        settingsControllerProvider.overrideWith(() => _Settings(profile)),
        configViewModelProvider.overrideWith(
          rxTxConnected ? _RxTxConnected.new : _NoRxTx.new,
        ),
        // Without a fixed Backpack the real provider is used, starting empty,
        // so a test can connect and swap Backpacks through its notifier.
        if (backpack != null)
          connectedBackpackProvider.overrideWithValue(backpack),
        connectivityServiceProvider.overrideWith(() => connectivity),
        screenWakelockProvider.overrideWithValue(wakelock),
        analyticsServiceProvider.overrideWithValue(analytics),
        deviceRepositoryProvider.overrideWithValue(DeviceRepository(dio)),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  BackpackFlashController controllerOf(ProviderContainer c) =>
      c.read(backpackFlashControllerProvider.notifier);
  BackpackFlashState stateOf(ProviderContainer c) =>
      c.read(backpackFlashControllerProvider);

  /// Selects the release and the product with this catalog key.
  Future<void> select(ProviderContainer c, String targetKey) async {
    final controller = controllerOf(c);
    await controller.selectVersion(_version);
    controller.selectTarget(
      stateOf(c).catalog.firstWhere((t) => t.targetKey == targetKey),
    );
  }

  group('flash outcome', () {
    test(
      'ok reply: success, one Backpack Flashed event, secrets stay out of it',
      () async {
        cacheRelease();
        final c = containerWith(backpack: _identity());
        await select(c, 'zorro_backpack');

        await controllerOf(c).flash();

        final s = stateOf(c);
        expect(s.status, BackpackFlashStatus.success);
        expect(s.progress, 1.0);
        expect(c.read(isFlashingProvider), isFalse);
        expect(wakelock.calls, ['enable', 'disable']);
        expect(connectivity.ensureBoundCalls, greaterThanOrEqualTo(1));

        expect(device.paths, ['/update']);
        expect(device.uploads.single.options.queryParameters, isEmpty);

        expect(analytics.events.map((e) => e.name), [
          'Backpack Flash Started',
          'Backpack Flashed',
        ]);
        final props = analytics.events.last.properties!;
        expect(props, {
          'type': 'txbp',
          'target': 'zorro_backpack',
          'firmware': 'ESP_TX_Backpack',
          'version': _version,
          'platform': 'esp8285',
          'targetCheck': 'matched',
          'deviceTarget': 'ESP_TX_Backpack',
          'uploadRetries': 0,
        });
        final sent = jsonEncode(props);
        for (final secret in [_bindPhrase, _ssid, _password]) {
          expect(sent, isNot(contains(secret)));
        }
      },
    );

    test('an ESP8285 image reaches the device gzipped exactly once, with the '
        'profile options applied', () async {
      cacheRelease();
      final c = containerWith(backpack: _identity());
      await select(c, 'zorro_backpack');

      await controllerOf(c).flash();

      final upload = device.uploads.single;
      final disposition = latin1.decode(upload.body, allowInvalid: true);
      expect(disposition, contains('filename="firmware.bin.gz"'));

      final image = _gunzipUpload(upload);
      // A second gzip layer would leave the gzip magic here instead of the
      // ESP image magic at 0x1000.
      expect(image[0], isNot(0x1f));
      expect(image[0x1000], 0xE9);
      expect(image.length, 0x1010 + 512 + 2048);

      final options = jsonDecode(
        utf8.decode(
          image.sublist(0x1010, 0x1010 + 512).takeWhile((b) => b != 0).toList(),
        ),
      ) as Map<String, dynamic>;
      expect(options['uid'], hasLength(6));
      expect(options['wifi-ssid'], _ssid);
      expect(options['wifi-on-interval'], 60);
      expect(options['product-name'], 'RadioMaster Zorro Backpack');
    });

    test('an ESP32 image is uploaded raw', () async {
      cacheRelease();
      final c = containerWith(backpack: _identity(target: 'C3_TX_Backpack'));
      await select(c, 'c3_backpack');

      await controllerOf(c).flash();

      expect(stateOf(c).status, BackpackFlashStatus.success);
      final body = latin1.decode(
        device.uploads.single.body,
        allowInvalid: true,
      );
      expect(body, contains('filename="firmware.bin"'));
      expect(body, isNot(contains('firmware.bin.gz')));
    });

    test('a device mismatch waits for confirmation and keeps the flashing '
        'lock', () async {
      cacheRelease();
      device = _FakeBackpackAdapter((_) => _reply('mismatch'));
      final c = containerWith(backpack: _identity(target: 'C3_TX_Backpack'));
      await select(c, 'c3_backpack');

      await controllerOf(c).flash();

      final s = stateOf(c);
      expect(s.status, BackpackFlashStatus.awaitingConfirmation);
      final check = s.pendingCheck as TargetMismatch;
      expect(check.reportedByDevice, isTrue);
      expect(check.selectedFirmware, 'C3_TX_Backpack');
      expect(c.read(isFlashingProvider), isTrue);
      expect(analytics.events.last.name, 'Backpack Flash Error');
      expect(analytics.events.last.properties!['errorType'], 'target_mismatch');
    });

    test('Force Flash re-uploads with force and does not call /forceupdate '
        'when the device accepts it', () async {
      cacheRelease();
      var first = true;
      device = _FakeBackpackAdapter((_) {
        final reply = first ? _reply('mismatch') : _reply('ok');
        first = false;
        return reply;
      });
      final c = containerWith(backpack: _identity(target: 'C3_TX_Backpack'));
      await select(c, 'c3_backpack');
      await controllerOf(c).flash();

      await controllerOf(c).forceFlash();

      expect(stateOf(c).status, BackpackFlashStatus.success);
      expect(device.paths, ['/update', '/update']);
      expect(device.uploads.last.options.queryParameters, {'force': '1'});
      expect(c.read(isFlashingProvider), isFalse);
      expect(analytics.events.last.properties!['targetCheck'], 'forced');
    });

    test('Force Flash confirms through /forceupdate only if the device still '
        'reports a mismatch', () async {
      cacheRelease();
      device = _FakeBackpackAdapter(
        (u) => u.options.path == '/forceupdate'
            ? _reply('ok')
            : _reply('mismatch'),
      );
      final c = containerWith(backpack: _identity(target: 'C3_TX_Backpack'));
      await select(c, 'c3_backpack');
      await controllerOf(c).flash();

      await controllerOf(c).forceFlash();

      expect(stateOf(c).status, BackpackFlashStatus.success);
      expect(device.paths, ['/update', '/update', '/forceupdate']);
    });

    test('a drop after the last byte is unconfirmed, not success', () async {
      cacheRelease();
      device = _FakeBackpackAdapter(
        (u) => throw DioException(
          requestOptions: u.options,
          type: DioExceptionType.unknown,
          error: 'Connection reset by peer',
          message: 'Connection reset by peer',
        ),
      );
      final c = containerWith(backpack: _identity());
      await select(c, 'zorro_backpack');

      await controllerOf(c).flash();

      final s = stateOf(c);
      expect(s.status, BackpackFlashStatus.error);
      expect(s.error, isA<FlashUnconfirmed>());
      expect(c.read(isFlashingProvider), isFalse);
      expect(
        analytics.events.last.properties!['errorType'],
        'flash_unconfirmed',
      );
    });

    test('an error reply is a failure carrying the device message', () async {
      cacheRelease();
      device = _FakeBackpackAdapter(
        (_) => _reply('error', msg: 'write failed'),
      );
      final c = containerWith(backpack: _identity());
      await select(c, 'zorro_backpack');

      await controllerOf(c).flash();

      final s = stateOf(c);
      expect(s.error, isA<FlashFailed>());
      expect(s.error!.detail, contains('write failed'));
      expect(c.read(isFlashingProvider), isFalse);
      expect(wakelock.calls, ['enable', 'disable']);
    });

    test('a release whose firmware is not an ESP image fails with the '
        'builder message and uploads nothing', () async {
      cacheRelease(zip: _zip(validFirmware: false));
      final c = containerWith(backpack: _identity());
      await select(c, 'zorro_backpack');

      await controllerOf(c).flash();

      final s = stateOf(c);
      expect(s.error, isA<FlashFailed>());
      expect(s.error!.detail, contains('magic byte'));
      expect(device.uploads, isEmpty);
      expect(c.read(isFlashingProvider), isFalse);
    });
  });

  group('guards in the controller', () {
    test('an RX/TX on the network blocks the flash and is reported as '
        'wrong_device_kind', () async {
      cacheRelease();
      final c = containerWith(rxTxConnected: true);
      await select(c, 'zorro_backpack');

      await controllerOf(c).flash();

      final s = stateOf(c);
      expect(s.status, BackpackFlashStatus.error);
      expect(s.error, isA<WrongDeviceKind>());
      expect(device.uploads, isEmpty);
      expect(
        analytics.events.last.properties!['errorType'],
        'wrong_device_kind',
      );
    });

    test('an unverifiable target asks, then flashes once confirmed', () async {
      cacheRelease();
      final c = containerWith(backpack: _identity(target: null));
      await select(c, 'zorro_backpack');

      await controllerOf(c).flash();
      expect(stateOf(c).status, BackpackFlashStatus.awaitingConfirmation);
      expect(stateOf(c).pendingCheck, isA<TargetUnverified>());
      expect(device.uploads, isEmpty);
      expect(c.read(isFlashingProvider), isFalse);

      await controllerOf(c).confirmUnverifiedTarget();

      expect(stateOf(c).status, BackpackFlashStatus.success);
      expect(analytics.events.last.properties!['targetCheck'], 'unverified');
    });

    test('an empty bind phrase asks before flashing', () async {
      cacheRelease();
      final c = containerWith(
        backpack: _identity(),
        profile: const FlashingProfile(id: 'p1', name: 'Profile'),
      );
      await select(c, 'zorro_backpack');

      await controllerOf(c).flash();
      expect(stateOf(c).error, isA<NoBindPhrase>());
      expect(device.uploads, isEmpty);

      controllerOf(c).resetStatus();
      await controllerOf(c).flash(ignoreMissingBindPhrase: true);
      expect(stateOf(c).status, BackpackFlashStatus.success);
      final image = _gunzipUpload(device.uploads.single);
      final options = utf8.decode(
        image.sublist(0x1010, 0x1010 + 512).takeWhile((b) => b != 0).toList(),
      );
      expect(jsonDecode(options), isNot(contains('uid')));
    });

    test('the flash never downloads: an uncached release is refused', () async {
      final c = containerWith(backpack: _identity());
      await controllerOf(c).selectVersion(_version);
      controllerOf(c).selectTarget(
        const BackpackTarget(
          vendorKey: 'radiomaster',
          vendorName: 'RadioMaster',
          kind: DeviceKind.txBackpack,
          targetKey: 'zorro_backpack',
          productName: 'RadioMaster Zorro Backpack',
          firmware: 'ESP_TX_Backpack',
          platform: 'esp8285',
          uploadMethods: ['wifi'],
        ),
      );

      await controllerOf(c).flash();

      expect(stateOf(c).error, isA<OfflineMissingFiles>());
      expect(device.uploads, isEmpty);
    });
  });

  group('flash lock', () {
    test('two un-awaited flash() calls produce exactly one upload', () async {
      cacheRelease();
      final c = containerWith(backpack: _identity());
      await select(c, 'zorro_backpack');

      final first = controllerOf(c).flash();
      final second = controllerOf(c).flash();
      await Future.wait([first, second]);

      expect(device.uploads, hasLength(1));
      expect(stateOf(c).status, BackpackFlashStatus.success);
      expect(c.read(isFlashingProvider), isFalse);
      expect(analytics.events.map((e) => e.name), [
        'Backpack Flash Started',
        'Backpack Flashed',
      ]);
    });

    Future<ProviderContainer> afterDeviceMismatch() async {
      cacheRelease();
      device = _FakeBackpackAdapter((_) => _reply('mismatch'));
      final c = containerWith(backpack: _identity(target: 'C3_TX_Backpack'));
      await select(c, 'c3_backpack');
      await controllerOf(c).flash();
      expect(stateOf(c).status, BackpackFlashStatus.awaitingConfirmation);
      expect(c.read(isFlashingProvider), isTrue);
      return c;
    }

    test('mismatch, then the cached zip is deleted, then forceFlash() ends in '
        'error with the lock released', () async {
      final c = await afterDeviceMismatch();
      File(p.join(docs.path, 'firmware_cache', 'backpack_v$_version.zip'))
          .deleteSync();

      await controllerOf(c).forceFlash();

      expect(stateOf(c).status, BackpackFlashStatus.error);
      expect(stateOf(c).error, isA<OfflineMissingFiles>());
      expect(c.read(isFlashingProvider), isFalse);
    });

    final selections = <String, void Function(BackpackFlashController)>{
      'selectKind': (ctl) => ctl.selectKind(DeviceKind.txBackpack),
      'selectVendor': (ctl) => ctl.selectVendor('RadioMaster'),
      'selectTarget': (ctl) => ctl.selectTarget(null),
      'selectVersion': (ctl) => unawaited(ctl.selectVersion(null)),
      'resetStatus': (ctl) => ctl.resetStatus(),
    };
    for (final entry in selections.entries) {
      test(
        '${entry.key} while awaiting confirmation releases the lock',
        () async {
          final c = await afterDeviceMismatch();

          entry.value(controllerOf(c));

          expect(stateOf(c).status, BackpackFlashStatus.idle);
          expect(c.read(isFlashingProvider), isFalse);
        },
      );
    }
  });

  group('selection', () {
    test('selectKind ignores RX/TX, which is not a Backpack kind', () {
      final c = containerWith();
      controllerOf(c).selectKind(DeviceKind.rxTx);
      expect(stateOf(c).selectedKind, DeviceKind.txBackpack);
    });

    test('selectKind accepts every Backpack kind', () {
      for (final kind in [
        DeviceKind.vrxBackpack,
        DeviceKind.timerBackpack,
        DeviceKind.aatBackpack,
      ]) {
        final c = containerWith();
        controllerOf(c).selectKind(kind);
        expect(stateOf(c).selectedKind, kind, reason: '$kind');
      }
    });

    test('selectKind clears vendor and target', () async {
      cacheRelease();
      final c = containerWith();
      await select(c, 'zorro_backpack');
      expect(stateOf(c).selectedVendor, 'RadioMaster');

      controllerOf(c).selectKind(DeviceKind.txBackpack);

      expect(stateOf(c).selectedVendor, isNull);
      expect(stateOf(c).selectedTarget, isNull);
    });

    test('selectVersion loads the catalog and keeps a target that still '
        'exists', () async {
      cacheRelease();
      final c = containerWith();
      await select(c, 'zorro_backpack');

      await controllerOf(c).selectVersion(_version);

      expect(stateOf(c).catalog, isNotEmpty);
      expect(stateOf(c).selectedTarget?.targetKey, 'zorro_backpack');
    });

    test(
      'selectVersion clears a target the new release lacks, silently',
      () async {
        cacheRelease();
        final c = containerWith();
        await select(c, 'zorro_backpack');
        File(p.join(docs.path, 'firmware_cache', 'backpack_v1.5.8.zip'))
            .writeAsBytesSync(
              _zip(
                catalog: {
                  'radiomaster': {
                    'name': 'RadioMaster',
                    'txbp': {'c3_backpack': _c3},
                  },
                },
              ),
            );

        await controllerOf(c).selectVersion('1.5.8');

        expect(stateOf(c).selectedTarget, isNull);
        expect(stateOf(c).error, isNull);
        expect(stateOf(c).status, BackpackFlashStatus.idle);
      },
    );

    test('auto-select picks the one product matching the reported name, '
        'ignoring case', () async {
      cacheRelease();
      final c = containerWith(
        backpack: _identity(productName: 'radiomaster c3 backpack'),
      );
      await controllerOf(c).selectVersion(_version);

      controllerOf(c).autoSelectFromConnectedBackpack();

      expect(stateOf(c).selectedTarget?.targetKey, 'c3_backpack');
    });

    test('auto-select leaves the choice alone when the name is not unique '
        'or the kind is not enabled', () async {
      cacheRelease(
        zip: _zip(
          catalog: {
            'a': {
              'name': 'A',
              'txbp': {'one': _zorro, 'two': _zorro},
            },
          },
        ),
      );
      final ambiguous = containerWith(
        backpack: _identity(productName: 'RadioMaster Zorro Backpack'),
      );
      await controllerOf(ambiguous).selectVersion(_version);
      controllerOf(ambiguous).autoSelectFromConnectedBackpack();
      expect(stateOf(ambiguous).selectedTarget, isNull);

      final vrx = containerWith(
        backpack: _identity(
          kind: DeviceKind.vrxBackpack,
          productName: 'RadioMaster VRx',
        ),
      );
      await controllerOf(vrx).selectVersion(_version);
      controllerOf(vrx).autoSelectFromConnectedBackpack();
      expect(stateOf(vrx).selectedTarget, isNull);
    });
  });

  group('auto-select across Backpack swaps', () {
    void connect(ProviderContainer c, String productName) => c
        .read(connectedBackpackProvider.notifier)
        .set(_identity(productName: productName));

    test(
      'replaces an auto-filled target when a different Backpack connects',
      () async {
        cacheRelease();
        final c = containerWith();
        await controllerOf(c).selectVersion(_version);

        connect(c, 'RadioMaster Zorro Backpack');
        controllerOf(c).autoSelectFromConnectedBackpack();
        expect(stateOf(c).selectedTarget?.targetKey, 'zorro_backpack');
        expect(stateOf(c).targetAutoSelected, isTrue);

        connect(c, 'RadioMaster C3 Backpack');
        controllerOf(c).autoSelectFromConnectedBackpack();
        expect(stateOf(c).selectedTarget?.targetKey, 'c3_backpack');
        expect(stateOf(c).targetAutoSelected, isTrue);
      },
    );

    test(
      'keeps the auto-filled target when the new name matches nothing',
      () async {
        cacheRelease();
        final c = containerWith();
        await controllerOf(c).selectVersion(_version);

        connect(c, 'RadioMaster Zorro Backpack');
        controllerOf(c).autoSelectFromConnectedBackpack();
        connect(c, 'Some Other Backpack');
        controllerOf(c).autoSelectFromConnectedBackpack();

        expect(stateOf(c).selectedTarget?.targetKey, 'zorro_backpack');
      },
    );

    test('never replaces a target the pilot picked by hand', () async {
      cacheRelease();
      final c = containerWith();
      await select(c, 'zorro_backpack');
      expect(stateOf(c).targetAutoSelected, isFalse);

      connect(c, 'RadioMaster C3 Backpack');
      controllerOf(c).autoSelectFromConnectedBackpack();

      expect(stateOf(c).selectedTarget?.targetKey, 'zorro_backpack');
    });

    test(
      'a release change that keeps the target keeps it auto-filled',
      () async {
        cacheRelease();
        final c = containerWith();
        await controllerOf(c).selectVersion(_version);
        connect(c, 'RadioMaster Zorro Backpack');
        controllerOf(c).autoSelectFromConnectedBackpack();

        await controllerOf(c).selectVersion(_version);

        expect(stateOf(c).selectedTarget?.targetKey, 'zorro_backpack');
        expect(stateOf(c).targetAutoSelected, isTrue);
      },
    );
  });

  group('profile options', () {
    test('valid values are saved to the active profile and flagged as '
        'autosaved', () async {
      final c = containerWith();

      await controllerOf(c).setBindPhrase('new phrase');
      await controllerOf(c).setWifiSsid('Other');
      await controllerOf(c).setWifiPassword('longenough');
      await controllerOf(c).setWifiOnInterval(120);

      final profile = c.read(settingsControllerProvider).profiles.single;
      expect(profile.bindPhrase, 'new phrase');
      expect(profile.wifiSsid, 'Other');
      expect(profile.wifiPassword, 'longenough');
      expect(profile.wifiOnInterval, 120);
      expect(stateOf(c).autosavingField, 'wifiOnInterval');
    });

    test('invalid values set a field error and are not saved', () async {
      final c = containerWith();

      await controllerOf(c).setWifiSsid('a' * 33);
      await controllerOf(c).setWifiPassword('short');

      expect(stateOf(c).wifiSsidError, FieldValidationError.ssidTooLong);
      expect(
        stateOf(c).wifiPasswordError,
        FieldValidationError.passwordTooShort,
      );
      final profile = c.read(settingsControllerProvider).profiles.single;
      expect(profile.wifiSsid, _ssid);
      expect(profile.wifiPassword, _password);
    });
  });
}

class _RxTxConnected extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => const RuntimeConfig();
}
