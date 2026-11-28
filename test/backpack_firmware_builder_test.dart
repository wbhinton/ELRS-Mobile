import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:elrs_mobile/src/features/backpack/utils/backpack_firmware_builder.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

const _fixtureDir = 'test/fixtures/backpack';

/// A minimal valid image: ESP magic and zero segments, so the trimmed length is
/// 64 bytes for esp32 and 0x1010 for esp8285.
Uint8List _syntheticFirmware(String platform) {
  final isEsp8285 = platform == 'esp8285';
  final bytes = Uint8List(isEsp8285 ? 0x1100 : 256);
  bytes[isEsp8285 ? 0x1000 : 0] = 0xE9;
  return bytes;
}

int _trimmedLength(String platform) => platform == 'esp8285' ? 0x1010 : 64;

Map<String, dynamic> _optionsOf(Uint8List image, String platform) {
  final start = _trimmedLength(platform);
  final raw = image.sublist(start, start + 512);
  final end = raw.indexOf(0);
  return jsonDecode(utf8.decode(raw.sublist(0, end < 0 ? 512 : end)))
      as Map<String, dynamic>;
}

Uint8List _build(
  String platform, {
  List<int> uid = const [],
  String ssid = '',
  String password = '',
  int interval = 60,
  String productName = 'Test Product',
}) {
  return BackpackFirmwareBuilder.build(
    firmware: _syntheticFirmware(platform),
    platform: platform,
    productName: productName,
    uid: uid,
    wifiSsid: ssid,
    wifiPassword: password,
    wifiOnInterval: interval,
    flashDiscriminator: 99,
  );
}

void main() {
  group('golden images match the Web Flasher', () {
    final manifest =
        jsonDecode(File('$_fixtureDir/golden_manifest.json').readAsStringSync())
            as Map<String, dynamic>;
    final version = manifest['version'] as String;
    final cases = (manifest['cases'] as List).cast<Map<String, dynamic>>();

    late Directory tmp;
    final zips = <String, String>{};

    setUpAll(() async {
      tmp = await Directory.systemTemp.createTemp('backpack_builder_test');
      for (final firmware
          in cases.map((c) => c['firmware'] as String).toSet()) {
        final base = GZipDecoder().decodeBytes(
          File(
            '$_fixtureDir/$version/$firmware.firmware.bin.gz',
          ).readAsBytesSync(),
        );
        final archive = Archive()
          ..addFile(
            ArchiveFile('firmware/$firmware/firmware.bin', base.length, base)
              ..compress = false,
          )
          ..addFile(
            ArchiveFile('firmware/hardware/targets.json', 2, utf8.encode('{}')),
          );
        final path = p.join(tmp.path, '$firmware.zip');
        File(path).writeAsBytesSync(ZipEncoder().encode(archive)!);
        zips[firmware] = path;
      }
    });

    tearDownAll(() => tmp.delete(recursive: true));

    BackpackBuildRequest requestFor(Map<String, dynamic> c) =>
        BackpackBuildRequest(
          zipPath: zips[c['firmware']]!,
          firmware: c['firmware'] as String,
          platform: c['platform'] as String,
          productName: c['product_name'] as String,
          uid: (c['uid'] as List).cast<int>(),
          wifiSsid: c['ssid'] as String,
          wifiPassword: c['password'] as String,
          wifiOnInterval: c['wifi_on_interval'] as int,
          flashDiscriminator: c['discriminator'] as int,
        );

    for (final c in cases) {
      test('${c['id']}: uploaded image equals the reference', () async {
        final payload = await buildBackpackUploadPayload(requestFor(c));

        final image = c['platform'] == 'esp8285'
            ? Uint8List.fromList(GZipDecoder().decodeBytes(payload.bytes))
            : payload.bytes;
        expect(image.length, c['length']);
        expect(payload.imageLength, c['length']);
        expect(sha256.convert(image).toString(), c['sha256']);
      });
    }

    test('the payload function runs under compute', () async {
      final c = cases.first;
      final payload = await compute(buildBackpackUploadPayload, requestFor(c));
      expect(payload.imageLength, c['length']);
    });

    test('a firmware missing from the package is rejected', () async {
      final c = cases.first;
      final request = BackpackBuildRequest(
        zipPath: zips[c['firmware']]!,
        firmware: 'No_Such_Backpack',
        platform: 'esp8285',
        productName: 'x',
      );
      await expectLater(
        buildBackpackUploadPayload(request),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('image layout', () {
    for (final platform in ['esp8285', 'esp32-c3']) {
      test(
        '$platform: trimmed firmware, 512 option bytes, 2048 zero bytes',
        () {
          final image = _build(platform);
          final trimmed = _trimmedLength(platform);

          expect(image.length, trimmed + 512 + 2048);
          expect(image.sublist(trimmed + 512), everyElement(0));
        },
      );

      test('$platform: optional keys are omitted and key order is fixed', () {
        final bare = _optionsOf(_build(platform), platform);
        expect(bare.keys.toList(), [
          'flash-discriminator',
          'wifi-on-interval',
          'product-name',
        ]);

        final full = _optionsOf(
          _build(
            platform,
            uid: [1, 2, 3, 4, 5, 6],
            ssid: 'Net',
            password: 'secretpw',
          ),
          platform,
        );
        expect(full.keys.toList(), [
          'flash-discriminator',
          'uid',
          'wifi-on-interval',
          'wifi-ssid',
          'wifi-password',
          'product-name',
        ]);
      });
    }

    test('SSID and password are trimmed and NUL-stripped', () {
      final options = _optionsOf(
        _build('esp32-c3', ssid: '  Net\x00 ', password: 'pw\x00pw '),
        'esp32-c3',
      );
      expect(options['wifi-ssid'], 'Net');
      expect(options['wifi-password'], 'pwpw');
    });

    test('a generated flash discriminator is within the Web Flasher range', () {
      final image = BackpackFirmwareBuilder.build(
        firmware: _syntheticFirmware('esp32-c3'),
        platform: 'esp32-c3',
        productName: 'x',
      );
      final discriminator =
          _optionsOf(image, 'esp32-c3')['flash-discriminator'] as int;
      expect(discriminator, inInclusiveRange(1, 0x7FFFFFFE));
    });
  });

  group('build rejects bad input', () {
    test('an image without the ESP magic byte', () {
      final firmware = _syntheticFirmware('esp32-c3')..[0] = 0;
      expect(
        () => BackpackFirmwareBuilder.build(
          firmware: firmware,
          platform: 'esp32-c3',
          productName: 'x',
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('an esp8285 image whose magic is at offset 0 instead of 0x1000', () {
      final firmware = _syntheticFirmware('esp8285')
        ..[0x1000] = 0
        ..[0] = 0xE9;
      expect(
        () => BackpackFirmwareBuilder.build(
          firmware: firmware,
          platform: 'esp8285',
          productName: 'x',
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('an unknown platform', () {
      expect(
        () => BackpackFirmwareBuilder.build(
          firmware: _syntheticFirmware('esp32-c3'),
          platform: 'stm32',
          productName: 'x',
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('options over 512 bytes, without echoing them', () {
      final ssid = 'S' * 300;
      final password = 'P' * 300;
      Object? error;
      try {
        _build('esp32-c3', ssid: ssid, password: password);
      } catch (e) {
        error = e;
      }
      expect(error, isA<FormatException>());
      expect(error.toString(), isNot(contains('SSSSS')));
      expect(error.toString(), isNot(contains('PPPPP')));
    });
  });

  group('encodeForUpload', () {
    test('esp8285 is gzipped with an eboot-safe header and correct ISIZE', () {
      final image = _build('esp8285');
      final payload = BackpackFirmwareBuilder.encodeForUpload(image, 'esp8285');

      expect(payload.filename, 'firmware.bin.gz');
      expect(payload.imageLength, image.length);
      expect(payload.bytes.sublist(0, 4), [0x1F, 0x8B, 0x08, 0x00]);
      final isize = ByteData.sublistView(
        payload.bytes,
        payload.bytes.length - 4,
      ).getUint32(0, Endian.little);
      expect(isize, image.length);
      expect(GZipDecoder().decodeBytes(payload.bytes), image);
    });

    test('esp32 is uploaded raw', () {
      final image = _build('esp32-c3');
      final payload = BackpackFirmwareBuilder.encodeForUpload(
        image,
        'esp32-c3',
      );

      expect(payload.filename, 'firmware.bin');
      expect(payload.bytes, image);
    });

    test('an unknown platform is rejected', () {
      expect(
        () => BackpackFirmwareBuilder.encodeForUpload(Uint8List(8), 'stm32'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
