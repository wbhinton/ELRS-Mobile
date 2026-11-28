import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:elrs_mobile/src/core/storage/firmware_cache_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

List<int> _zip(Map<String, String> entries) {
  final archive = Archive();
  entries.forEach((name, content) {
    final bytes = utf8.encode(content);
    archive.addFile(ArchiveFile(name, bytes.length, bytes));
  });
  return ZipEncoder().encode(archive)!;
}

void main() {
  late Directory docs;
  late Directory cacheDir;
  late FirmwareCacheService service;

  setUp(() async {
    docs = await Directory.systemTemp.createTemp('backpack_cache_test');
    cacheDir = Directory(p.join(docs.path, 'firmware_cache'))..createSync();
    service = FirmwareCacheService(documentsDir: docs);
  });

  tearDown(() async {
    await docs.delete(recursive: true);
  });

  File write(
    String name, {
    List<int> bytes = const [1, 2, 3],
    int ageMinutes = 0,
  }) {
    final f = File(p.join(cacheDir.path, name))..writeAsBytesSync(bytes);
    f.setLastModifiedSync(
      DateTime.now().subtract(Duration(minutes: ageMinutes)),
    );
    return f;
  }

  bool exists(String name) => File(p.join(cacheDir.path, name)).existsSync();

  test(
    'listing returns only committed backpack zips at or above 1.5.0, newest first, and deletes .part files',
    () async {
      write('backpack_v1.5.9.zip');
      write('backpack_v1.5.0.zip');
      write('backpack_v1.4.0.zip');
      write('backpack_v1.6.0.zip.part');
      write('expresslrs_v3.5.0.zip');
      write('expresslrs_hardware_v3.5.0.zip');

      expect(await service.getCachedBackpackVersions(), ['1.5.9', '1.5.0']);
      expect(exists('backpack_v1.6.0.zip.part'), isFalse);
    },
  );

  test('RX/TX listing ignores backpack files', () async {
    write('backpack_v1.5.9.zip');
    write('expresslrs_v3.5.0.zip');
    write('expresslrs_hardware_v3.5.0.zip');

    expect(await service.getCachedVersions(), ['3.5.0']);
  });

  test(
    'eviction with limit 2 leaves 2 RX/TX and 2 backpack releases intact',
    () async {
      for (final v in ['3.5.0', '3.4.0']) {
        write('expresslrs_v$v.zip');
        write('expresslrs_hardware_v$v.zip');
      }
      write('backpack_v1.5.9.zip');
      write('backpack_v1.5.8.zip');

      await service.evictOldestVersions(2);
      await service.evictOldestBackpackVersions(2);

      for (final name in [
        'expresslrs_v3.5.0.zip',
        'expresslrs_v3.4.0.zip',
        'backpack_v1.5.9.zip',
        'backpack_v1.5.8.zip',
      ]) {
        expect(exists(name), isTrue, reason: name);
      }
    },
  );

  test(
    'backpack eviction removes the oldest by mtime and leaves RX/TX files',
    () async {
      write('backpack_v1.5.9.zip', ageMinutes: 30);
      write('backpack_v1.5.8.zip', ageMinutes: 20);
      write('backpack_v1.5.7.zip', ageMinutes: 10);
      write('expresslrs_v3.5.0.zip', ageMinutes: 100);
      write('expresslrs_hardware_v3.5.0.zip', ageMinutes: 100);

      await service.evictOldestBackpackVersions(2);

      expect(exists('backpack_v1.5.9.zip'), isFalse);
      expect(exists('backpack_v1.5.8.zip'), isTrue);
      expect(exists('backpack_v1.5.7.zip'), isTrue);
      expect(exists('expresslrs_v3.5.0.zip'), isTrue);
    },
  );

  test('RX/TX eviction leaves backpack files', () async {
    for (final v in ['3.5.0', '3.4.0']) {
      write('expresslrs_v$v.zip', ageMinutes: v == '3.4.0' ? 50 : 5);
      write('expresslrs_hardware_v$v.zip');
    }
    write('backpack_v1.5.9.zip', ageMinutes: 200);

    await service.evictOldestVersions(1);

    expect(exists('expresslrs_v3.4.0.zip'), isFalse);
    expect(exists('backpack_v1.5.9.zip'), isTrue);
  });

  test('commit renames a valid package into place', () async {
    final part = write(
      'backpack_v1.5.9.zip.part',
      bytes: _zip({
        'firmware/hardware/targets.json': '{"vendor":{}}',
        'firmware/X/firmware.bin': 'x',
      }),
    );

    final committed = await service.commitBackpackDownload('1.5.9', part);

    expect(p.basename(committed.path), 'backpack_v1.5.9.zip');
    expect(exists('backpack_v1.5.9.zip.part'), isFalse);
    expect(await service.getCachedBackpackVersions(), ['1.5.9']);
  });

  test(
    'commit rejects and removes corrupt zips and packages without a valid catalog',
    () async {
      final cases = {
        'corrupt': [1, 2, 3, 4],
        'missing catalog': _zip({'firmware/X/firmware.bin': 'x'}),
        'catalog not an object': _zip({
          'firmware/hardware/targets.json': '[1]',
        }),
        'catalog not json': _zip({'firmware/hardware/targets.json': 'nope'}),
      };
      for (final entry in cases.entries) {
        final part = write('backpack_v1.5.9.zip.part', bytes: entry.value);
        await expectLater(
          service.commitBackpackDownload('1.5.9', part),
          throwsA(isA<FormatException>()),
          reason: entry.key,
        );
        expect(exists('backpack_v1.5.9.zip.part'), isFalse, reason: entry.key);
        expect(exists('backpack_v1.5.9.zip'), isFalse, reason: entry.key);
      }
    },
  );

  test(
    'backpack size counts backpack files only while total size counts both; clearCache removes both',
    () async {
      write('backpack_v1.5.9.zip', bytes: List.filled(1024 * 1024, 0));
      write('expresslrs_v3.5.0.zip', bytes: List.filled(2 * 1024 * 1024, 0));

      expect(await service.getBackpackCacheSizeMb(), closeTo(1.0, 0.001));
      expect(await service.getCacheSizeMb(), closeTo(3.0, 0.001));

      await service.clearCache();

      expect(exists('backpack_v1.5.9.zip'), isFalse);
      expect(exists('expresslrs_v3.5.0.zip'), isFalse);
    },
  );
}
