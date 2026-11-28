import 'dart:io';

import 'package:archive/archive.dart';
import 'package:elrs_mobile/src/core/storage/firmware_cache_service.dart';
import 'package:elrs_mobile/src/features/backpack/presentation/backpack_releases_controller.dart';
import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

class _Settings extends SettingsController {
  @override
  SettingsState build() => const SettingsState(maxCachedVersions: 5);
}

void main() {
  late Directory docs;
  late Directory cacheDir;
  late ProviderContainer container;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    docs = await Directory.systemTemp.createTemp('settings_cache_limit');
    cacheDir = Directory(p.join(docs.path, 'firmware_cache'))..createSync();
    container = ProviderContainer(
      overrides: [
        firmwareCacheServiceProvider.overrideWithValue(
          FirmwareCacheService(documentsDir: docs),
        ),
        settingsControllerProvider.overrideWith(_Settings.new),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await docs.delete(recursive: true);
  });

  void write(String name, int ageMinutes) {
    final file = File(p.join(cacheDir.path, name))
      ..writeAsBytesSync(ZipEncoder().encode(Archive())!);
    file.setLastModifiedSync(
      DateTime.now().subtract(Duration(minutes: ageMinutes)),
    );
  }

  void writeRxTx(String version, int ageMinutes) {
    write('expresslrs_v$version.zip', ageMinutes);
    write('expresslrs_hardware_v$version.zip', ageMinutes);
  }

  bool exists(String name) => File(p.join(cacheDir.path, name)).existsSync();

  test(
    'lowering the limit trims each kind on its own and refreshes the Backpack tab',
    () async {
      writeRxTx('3.3.0', 50);
      writeRxTx('3.4.0', 40);
      write('backpack_v1.5.0.zip', 30);
      write('backpack_v1.5.8.zip', 20);
      write('backpack_v1.5.9.zip', 10);

      await container
          .read(settingsControllerProvider.notifier)
          .setMaxCachedVersions(2);

      expect(exists('backpack_v1.5.0.zip'), isFalse);
      expect(exists('backpack_v1.5.8.zip'), isTrue);
      expect(exists('backpack_v1.5.9.zip'), isTrue);
      expect(exists('expresslrs_v3.3.0.zip'), isTrue);
      expect(exists('expresslrs_v3.4.0.zip'), isTrue);
      expect(
        container.read(backpackReleasesControllerProvider).cachedVersions,
        ['1.5.9', '1.5.8'],
      );
    },
  );

  test(
    'lowering the limit never evicts Backpack files to make room for RX/TX',
    () async {
      writeRxTx('3.3.0', 50);
      writeRxTx('3.4.0', 40);
      writeRxTx('3.5.0', 30);
      write('backpack_v1.5.9.zip', 10);

      await container
          .read(settingsControllerProvider.notifier)
          .setMaxCachedVersions(2);

      expect(exists('expresslrs_v3.3.0.zip'), isFalse);
      expect(exists('expresslrs_v3.4.0.zip'), isTrue);
      expect(exists('expresslrs_v3.5.0.zip'), isTrue);
      expect(exists('backpack_v1.5.9.zip'), isTrue);
    },
  );
}
