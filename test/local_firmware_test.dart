import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:elrs_mobile/src/core/analytics/analytics_service.dart';
import 'package:elrs_mobile/src/core/networking/connectivity_service.dart';
import 'package:elrs_mobile/src/core/utils/screen_wakelock.dart';
import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/config/state/connected_backpack_provider.dart';
import 'package:elrs_mobile/src/features/flashing/data/device_repository.dart';
import 'package:elrs_mobile/src/features/flashing/data/local_firmware_source.dart';
import 'package:elrs_mobile/src/features/flashing/data/targets_provider.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_error.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/flashing_controller.dart';
import 'package:elrs_mobile/src/features/flashing/utils/local_firmware.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _binaries = 'firmware_testing/binaries';

Uint8List _read(String name) => File('$_binaries/$name').readAsBytesSync();

/// A minimal ESP image header: [entry] address and, for ESP32-family
/// images, the extended header's [chipId].
Uint8List _image({required int entry, int chipId = 0, int length = 64}) {
  final bytes = Uint8List(length);
  final data = ByteData.sublistView(bytes);
  bytes[0] = 0xE9;
  bytes[1] = 3; // segment count
  data.setUint32(4, entry, Endian.little);
  data.setUint16(12, chipId, Endian.little);
  bytes[23] = 1; // hash appended
  return bytes;
}

final _esp32 = _image(entry: 0x400859d0);
final _esp32c3 = _image(entry: 0x40384776, chipId: 5);
final _esp8285 = _image(entry: 0x4010f480);

Uint8List _gzip(Uint8List bytes) =>
    Uint8List.fromList(GZipEncoder().encode(bytes)!);

Matcher _rejected(LocalFirmwareProblem problem) => throwsA(
  isA<LocalFirmwareException>().having((e) => e.problem, 'problem', problem),
);

class _Device extends ConfigViewModel {
  _Device(this.config);
  final RuntimeConfig? config;
  @override
  FutureOr<RuntimeConfig?> build() => config;
}

class _FakeSource extends LocalFirmwareSource {
  _FakeSource(this.result);
  final FutureOr<PickedFirmwareFile?> Function() result;
  @override
  Future<PickedFirmwareFile?> pick() async => result();
}

class _FakeConnectivity extends ConnectivityService {
  int unbindCalls = 0;

  @override
  Stream<List<ConnectivityResult>> build() => const Stream.empty();

  @override
  Future<void> unbind() async => unbindCalls++;

  @override
  Future<bool> bindToWiFi({int retries = 3}) async => true;

  @override
  Future<void> ensureBound() async {}
}

class _FakeWakelock implements ScreenWakelock {
  @override
  Future<void> enable() async {}

  @override
  Future<void> disable() async {}
}

class _FakeAnalytics implements AnalyticsService {
  final events = <String>[];

  @override
  Future<void> init() async {}

  @override
  bool get isFirstLaunch => false;

  @override
  Future<void> trackEvent(
    String name, [
    Map<String, dynamic>? properties,
  ]) async => events.add(name);
}

class _Upload {
  _Upload(this.options, this.body);
  final RequestOptions options;
  final Uint8List body;

  /// The uploaded file: the multipart part cut out using `X-FileSize`.
  Uint8List file(Uint8List expectedStart) {
    final size = int.parse(options.headers['X-FileSize'] as String);
    for (var i = 0; i + size <= body.length; i++) {
      if (body[i] == expectedStart[0] && body[i + 1] == expectedStart[1]) {
        return body.sublist(i, i + size);
      }
    }
    throw StateError('file not found in the upload');
  }
}

/// The ExpressLRS device on the other end of the WiFi link.
class _FakeDevice implements HttpClientAdapter {
  _FakeDevice(this.respond);

  final String Function(_Upload upload) respond;
  final uploads = <_Upload>[];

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
    return ResponseBody.fromString(
      jsonEncode({'status': respond(upload), 'msg': ''}),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('espImageChip', () {
    test('reads the chip from real ExpressLRS builds', () {
      expect(
        espImageChip(
          _read('ELRS_RadioMaster_Pocket_Internal_2.4GHz_TX_Firmware.bin'),
        ),
        'esp32',
      );
      expect(
        espImageChip(
          _read('ELRS_GEPRC_C3_900_2400_Gemini_Xrossband_RX_Firmware.bin'),
        ),
        'esp32-c3',
      );
      final esp8285 = GZipDecoder().decodeBytes(
        _read('ELRS_BETAFPV_PWM_2.4GHz_RX_Firmware.gz'),
      );
      expect(espImageChip(Uint8List.fromList(esp8285)), 'esp8285');
    });

    test('maps ESP32-family chip IDs', () {
      expect(espImageChip(_image(entry: 0x40380000, chipId: 9)), 'esp32-s3');
      expect(espImageChip(_image(entry: 0x40020000, chipId: 2)), 'esp32-s2');
      expect(espImageChip(_image(entry: 0x40380000, chipId: 13)), 'esp32-c6');
    });

    test('is unknown for an unrecognised or implausible header', () {
      expect(espImageChip(_image(entry: 0x40380000, chipId: 99)), isNull);
      final badReserved = _image(entry: 0x40080000)..[20] = 7;
      expect(espImageChip(badReserved), isNull);
      expect(espImageChip(Uint8List.fromList([0xE9, 1, 2])), isNull);
    });
  });

  group('inspectLocalFirmware', () {
    test('accepts raw and gzipped ESP images without changing them', () {
      final raw = inspectLocalFirmware(_esp32, 'fw.bin');
      expect(raw.bytes, same(_esp32));
      expect(raw.gzipped, isFalse);
      expect(raw.chip, 'esp32');

      final gz = _gzip(_esp8285);
      final packed = inspectLocalFirmware(gz, 'fw.bin.gz');
      expect(packed.bytes, same(gz));
      expect(packed.gzipped, isTrue);
      expect(packed.chip, 'esp8285');
    });

    test('rejects empty, oversized and non-ESP files', () {
      expect(
        () => inspectLocalFirmware(Uint8List(0), 'a.bin'),
        _rejected(LocalFirmwareProblem.empty),
      );
      expect(
        () => inspectLocalFirmware(
          Uint8List(maxLocalFirmwareBytes + 1)..[0] = 0xE9,
          'a.bin',
        ),
        _rejected(LocalFirmwareProblem.tooLarge),
      );
      // An STM32 image starts with its stack pointer, not 0xE9.
      expect(
        () => inspectLocalFirmware(
          Uint8List.fromList([0x00, 0x50, 0x00, 0x20]),
          'stm32.bin',
        ),
        _rejected(LocalFirmwareProblem.notEspImage),
      );
      expect(
        () => inspectLocalFirmware(
          Uint8List.fromList([0x1f, 0x8b, 1, 2, 3]),
          'broken.gz',
        ),
        _rejected(LocalFirmwareProblem.notEspImage),
      );
      expect(
        () => inspectLocalFirmware(_gzip(Uint8List.fromList([1, 2])), 'a.gz'),
        _rejected(LocalFirmwareProblem.notEspImage),
      );
    });

    test('rejects a merged image with a partition table', () {
      final merged = _image(entry: 0x403c0000, chipId: 5, length: 0x9000)
        ..[0x8000] = 0xAA
        ..[0x8001] = 0x50;
      expect(
        () => inspectLocalFirmware(merged, 'merged.bin'),
        _rejected(LocalFirmwareProblem.mergedImage),
      );
    });

    test('rejects a gzipped ESP32 image', () {
      expect(
        () => inspectLocalFirmware(_gzip(_esp32c3), 'c3.bin.gz'),
        _rejected(LocalFirmwareProblem.gzipNotSupported),
      );
    });
  });

  group('localFirmwareUpload', () {
    test('sends an ESP32 image unchanged', () {
      final fw = inspectLocalFirmware(_esp32, 'my build.bin');
      final upload = localFirmwareUpload(fw, deviceChip: 'esp32');
      expect(upload.bytes, same(_esp32));
      expect(upload.filename, 'my build.bin');
    });

    test('gzips a raw ESP8285 image, which unpacks to the same bytes', () {
      final fw = inspectLocalFirmware(_esp8285, 'firmware.bin');
      final upload = localFirmwareUpload(fw, deviceChip: 'esp8285');
      expect(upload.filename, 'firmware.bin.gz');
      expect(GZipDecoder().decodeBytes(upload.bytes), _esp8285);
    });

    test('sends a gzipped ESP8285 image as it is', () {
      final gz = _read('ELRS_BETAFPV_PWM_2.4GHz_RX_Firmware.gz');
      final fw = inspectLocalFirmware(gz, 'betafpv.gz');
      final upload = localFirmwareUpload(fw, deviceChip: null);
      expect(upload.bytes, same(gz));
      expect(upload.filename, 'betafpv.bin.gz');
    });

    test('uses the device chip when the header has none', () {
      final unknown = _image(entry: 0x40380000, chipId: 99);
      final fw = inspectLocalFirmware(unknown, 'x');
      expect(fw.chip, isNull);
      expect(
        localFirmwareUpload(fw, deviceChip: 'esp8285').filename,
        'x.bin.gz',
      );
      expect(localFirmwareUpload(fw, deviceChip: 'esp32').filename, 'x.bin');
      expect(localFirmwareUpload(fw).bytes, same(unknown));
    });

    test('blocks an image for a different chip', () {
      final fw = inspectLocalFirmware(_esp32c3, 'c3.bin');
      expect(
        () => localFirmwareUpload(fw, deviceChip: 'esp32'),
        throwsA(
          isA<LocalFirmwareException>()
              .having(
                (e) => e.problem,
                'problem',
                LocalFirmwareProblem.chipMismatch,
              )
              .having((e) => e.imageChip, 'imageChip', 'esp32-c3')
              .having((e) => e.deviceChip, 'deviceChip', 'esp32'),
        ),
      );
    });

    test('blocks a gzipped image for an ESP32 device', () {
      final gz = _gzip(_image(entry: 0x40380000, chipId: 99));
      final fw = inspectLocalFirmware(gz, 'x.gz');
      expect(
        () => localFirmwareUpload(fw, deviceChip: 'esp32-c3'),
        _rejected(LocalFirmwareProblem.gzipNotSupported),
      );
    });
  });

  group('FlashingController local firmware', () {
    late _FakeConnectivity connectivity;
    late _FakeAnalytics analytics;

    Future<ProviderContainer> container({
      RuntimeConfig? device,
      BackpackIdentity? backpack,
      FutureOr<PickedFirmwareFile?> Function()? pick,
      _FakeDevice? adapter,
    }) async {
      connectivity = _FakeConnectivity();
      analytics = _FakeAnalytics();
      final dio = Dio(BaseOptions(baseUrl: 'http://10.0.0.1/'))
        ..httpClientAdapter = adapter ?? _FakeDevice((_) => 'ok');
      final c = ProviderContainer(
        overrides: [
          connectivityServiceProvider.overrideWith(() => connectivity),
          screenWakelockProvider.overrideWithValue(_FakeWakelock()),
          analyticsServiceProvider.overrideWithValue(analytics),
          deviceRepositoryProvider.overrideWithValue(
            DeviceRepository(dio, retryDelays: const []),
          ),
          configViewModelProvider.overrideWith(() => _Device(device)),
          targetsProvider.overrideWith((ref) async => const []),
          if (backpack != null)
            connectedBackpackProvider.overrideWithValue(backpack),
          localFirmwareSourceProvider.overrideWithValue(
            _FakeSource(pick ?? () => null),
          ),
        ],
      );
      addTearDown(c.dispose);
      c.listen(configViewModelProvider, (_, _) {});
      await c.read(configViewModelProvider.future);
      return c;
    }

    const esp32Rx = RuntimeConfig(
      productName: 'ELRS Device',
      target: 'UNIFIED_ESP32_2400_RX',
      activeIp: '10.0.0.1',
    );

    test('uploads the picked file byte for byte', () async {
      final image = _read(
        'ELRS_RadioMaster_Pocket_Internal_2.4GHz_TX_Firmware.bin',
      );
      final adapter = _FakeDevice((_) => 'ok');
      final c = await container(
        device: esp32Rx,
        adapter: adapter,
        pick: () => (bytes: image, name: 'pocket.bin'),
      );
      final controller = c.read(flashingControllerProvider.notifier);
      await controller.pickLocalFirmware();
      await controller.flashLocalFirmware();

      expect(c.read(flashingControllerProvider).status, FlashingStatus.success);
      expect(adapter.uploads, hasLength(1));
      final upload = adapter.uploads.single;
      expect(upload.options.path, '/update');
      expect(upload.options.queryParameters, isEmpty);
      expect(upload.file(image), image);
      expect(
        utf8.decode(upload.body, allowMalformed: true),
        contains('filename="pocket.bin"'),
      );
      // Nothing is downloaded, so the link to the device is never released.
      expect(connectivity.unbindCalls, 0);
      expect(
        analytics.events,
        containsAll(['Flash Started', 'Firmware Flashed']),
      );
    });

    test('Force Flash after a device mismatch resends the same file', () async {
      final adapter = _FakeDevice(
        (u) => u.options.queryParameters['force'] == '1' ? 'ok' : 'mismatch',
      );
      final c = await container(
        device: esp32Rx,
        adapter: adapter,
        pick: () => (bytes: _esp32, name: 'custom.bin'),
      );
      final controller = c.read(flashingControllerProvider.notifier);
      await controller.pickLocalFirmware();
      await controller.flashLocalFirmware();
      expect(
        c.read(flashingControllerProvider).status,
        FlashingStatus.mismatch,
      );

      await controller.forceUpdate();

      expect(c.read(flashingControllerProvider).status, FlashingStatus.success);
      expect(adapter.uploads, hasLength(2));
      expect(adapter.uploads.last.options.queryParameters, {'force': '1'});
      expect(adapter.uploads.last.file(_esp32), _esp32);
    });

    test('a catalog flash leaves local mode', () async {
      final c = await container(
        device: esp32Rx,
        pick: () => (bytes: _esp32, name: 'custom.bin'),
      );
      final controller = c.read(flashingControllerProvider.notifier);
      await controller.pickLocalFirmware();
      await controller.flashLocalFirmware();
      expect(
        c.read(flashingControllerProvider).localFirmwareName,
        'custom.bin',
      );

      // No target selected, so this stops at the first guard.
      await controller.flash();
      expect(c.read(flashingControllerProvider).localFirmwareName, isNull);
    });

    test('a cancelled pick changes nothing', () async {
      final c = await container();
      final picked = await c
          .read(flashingControllerProvider.notifier)
          .pickLocalFirmware();
      expect(picked, isNull);
      expect(c.read(flashingControllerProvider).status, FlashingStatus.idle);
      expect(c.read(flashingControllerProvider).error, isNull);
    });

    test('a picked image is checked and returned', () async {
      final c = await container(pick: () => (bytes: _esp32c3, name: 'c3.bin'));
      final picked = await c
          .read(flashingControllerProvider.notifier)
          .pickLocalFirmware();
      expect(picked?.chip, 'esp32-c3');
      expect(picked?.name, 'c3.bin');
    });

    test('a file that is not firmware is reported', () async {
      final c = await container(
        pick: () => (bytes: Uint8List.fromList([1, 2, 3]), name: 'notes.txt'),
      );
      final picked = await c
          .read(flashingControllerProvider.notifier)
          .pickLocalFirmware();
      expect(picked, isNull);
      final state = c.read(flashingControllerProvider);
      expect(state.status, FlashingStatus.error);
      expect(
        state.error,
        isA<LocalFirmwareRejected>().having(
          (e) => e.problem,
          'problem',
          LocalFirmwareProblem.notEspImage,
        ),
      );
    });

    test('an unreadable file is reported', () async {
      final c = await container(
        pick: () => throw const FileSystemException('Permission denied'),
      );
      await c.read(flashingControllerProvider.notifier).pickLocalFirmware();
      expect(
        c.read(flashingControllerProvider).error,
        isA<LocalFirmwareUnreadable>(),
      );
    });

    test('an image for another chip is blocked before upload', () async {
      final c = await container(
        device: const RuntimeConfig(
          productName: 'ELRS Device',
          target: 'UNIFIED_ESP32_2400_RX',
          activeIp: '10.0.0.1',
        ),
        pick: () => (bytes: _esp32c3, name: 'c3.bin'),
      );
      final controller = c.read(flashingControllerProvider.notifier);
      await controller.pickLocalFirmware();
      await controller.flashLocalFirmware();

      final state = c.read(flashingControllerProvider);
      expect(state.status, FlashingStatus.error);
      expect(state.localFirmwareName, 'c3.bin');
      expect(
        state.error,
        isA<LocalFirmwareRejected>()
            .having(
              (e) => e.problem,
              'problem',
              LocalFirmwareProblem.chipMismatch,
            )
            .having((e) => e.deviceChip, 'deviceChip', 'esp32'),
      );
    });

    test('a connected Backpack is refused', () async {
      final c = await container(
        backpack: const BackpackIdentity(
          ip: '10.0.0.1',
          kind: DeviceKind.txBackpack,
          source: DeviceIdentitySource.mdns,
        ),
        pick: () => (bytes: _esp32, name: 'rx.bin'),
      );
      final controller = c.read(flashingControllerProvider.notifier);
      await controller.pickLocalFirmware();
      await controller.flashLocalFirmware();
      expect(c.read(flashingControllerProvider).error, isA<WrongDeviceKind>());
    });

    test('no device connected is reported', () async {
      final c = await container(pick: () => (bytes: _esp32, name: 'rx.bin'));
      final controller = c.read(flashingControllerProvider.notifier);
      await controller.pickLocalFirmware();
      await controller.flashLocalFirmware();
      expect(
        c.read(flashingControllerProvider).error,
        isA<NoDeviceConnected>(),
      );
    });
  });
}
