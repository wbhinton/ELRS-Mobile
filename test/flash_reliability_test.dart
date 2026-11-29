import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:elrs_mobile/src/core/l10n_delegates.dart';
import 'package:elrs_mobile/src/core/networking/discovery_service.dart';
import 'package:elrs_mobile/src/features/flashing/data/device_repository.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_error.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('failureCode', () {
    test('classifies the device and network failures the dashboard tracks', () {
      expect(
        failureCode(
          Exception('DioException: No host specified in URI /update'),
        ),
        'no_host',
      );
      expect(
        failureCode(Exception('Flashing failed: Wrong Magic Byte')),
        'wrong_magic_byte',
      );
      expect(
        failureCode(Exception('Flashing failed: Not Enough Space')),
        'not_enough_space',
      );
      expect(failureCode(Exception('mismatch')), 'target_mismatch');
      expect(
        failureCode(const SocketException('Connection refused')),
        'connection_refused',
      );
      expect(
        failureCode(Exception('Connection reset by peer')),
        'connection_reset',
      );
      expect(failureCode(Exception('connection timed out')), 'timeout');
      expect(failureCode(Exception('something odd')), 'other');
    });
  });

  group('checkFirmwareImage', () {
    final espImage = Uint8List.fromList([0xE9, 0x03, 0x02, 0x20, 1, 2, 3]);
    final gzipped = Uint8List.fromList(GZipEncoder().encode(espImage)!);

    test('accepts a raw ESP image on every ESP platform', () {
      for (final platform in ['esp8285', 'esp32', 'esp32-c3', 'esp32-s3']) {
        expect(() => checkFirmwareImage(espImage, platform), returnsNormally);
      }
    });

    test('accepts a gzipped image on ESP8285, which unpacks it', () {
      expect(() => checkFirmwareImage(gzipped, 'esp8285'), returnsNormally);
    });

    test('rejects a gzipped image on ESP32, which only takes raw images', () {
      expect(
        () => checkFirmwareImage(gzipped, 'esp32'),
        throwsA(isA<FirmwareImageException>()),
      );
    });

    test('rejects an image without the ESP header byte', () {
      expect(
        () => checkFirmwareImage(Uint8List.fromList([0, 1, 2]), 'esp32'),
        throwsA(isA<FirmwareImageException>()),
      );
      expect(
        () => checkFirmwareImage(Uint8List(0), 'esp8285'),
        throwsA(isA<FirmwareImageException>()),
      );
    });

    test('skips non-ESP platforms', () {
      final notEsp = Uint8List.fromList([0, 1, 2]);
      expect(() => checkFirmwareImage(notEsp, 'stm32'), returnsNormally);
      expect(() => checkFirmwareImage(notEsp, null), returnsNormally);
    });
  });

  group('resolveAppLocale', () {
    const supported = AppLocalizations.supportedLocales;
    String resolve(List<Locale> preferred) =>
        resolveAppLocale(preferred, supported).languageCode;

    test('maps every Norwegian code to the Bokmål translation', () {
      expect(resolve([const Locale('nb', 'NO')]), 'nb');
      expect(resolve([const Locale('no')]), 'nb');
      expect(resolve([const Locale('nn', 'NO'), const Locale('de')]), 'nb');
    });

    test('maps the legacy Indonesian code', () {
      expect(resolve([const Locale('in', 'ID')]), 'id');
    });

    test('matches regional variants on language', () {
      expect(resolve([const Locale('pt', 'BR')]), 'pt');
      expect(
        resolve([
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
        ]),
        'zh',
      );
    });

    test('uses the next preferred language that is translated', () {
      expect(resolve([const Locale('fi'), const Locale('sv')]), 'sv');
    });

    test('falls back to English when nothing matches', () {
      expect(resolve([const Locale('fi'), const Locale('hu')]), 'en');
      expect(resolve([]), 'en');
      expect(resolveAppLocale(null, supported).languageCode, 'en');
    });
  });

  group('isSocketInUseError', () {
    test('recognises a busy mDNS port however it is reported', () {
      expect(
        isSocketInUseError(
          const SocketException(
            'Failed to create datagram socket',
            osError: OSError('Address already in use', 98),
          ),
        ),
        isTrue,
      );
      expect(
        isSocketInUseError(Exception('bind failed (OS Error: errno = 48)')),
        isTrue,
      );
      expect(
        isSocketInUseError(const SocketException('Network is unreachable')),
        isFalse,
      );
    });
  });
}
