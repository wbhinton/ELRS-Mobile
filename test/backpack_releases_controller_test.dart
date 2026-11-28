import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:dio/dio.dart';
import 'package:elrs_mobile/src/core/networking/connection_repository.dart';
import 'package:elrs_mobile/src/core/storage/firmware_cache_service.dart';
import 'package:elrs_mobile/src/features/backpack/data/backpack_releases_repository.dart';
import 'package:elrs_mobile/src/features/backpack/domain/backpack_release.dart';
import 'package:elrs_mobile/src/features/backpack/presentation/backpack_releases_controller.dart';
import 'package:elrs_mobile/src/features/firmware_manager/presentation/firmware_manager_error.dart';
import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

List<int> _validZip() {
  final catalog = utf8.encode('{}');
  final archive = Archive()
    ..addFile(
      ArchiveFile('firmware/hardware/targets.json', catalog.length, catalog),
    );
  return ZipEncoder().encode(archive)!;
}

class _Settings extends SettingsController {
  _Settings(this.limit);
  final int limit;

  @override
  SettingsState build() => SettingsState(maxCachedVersions: limit);
}

class _FakeRepository implements BackpackReleasesRepository {
  _FakeRepository(this.cache);

  final FirmwareCacheService cache;
  List<BackpackRelease> releases = const [
    BackpackRelease(version: '1.5.9', hash: 'h9'),
    BackpackRelease(version: '1.5.8', hash: 'h8'),
    BackpackRelease(version: '1.5.0', hash: 'h0'),
  ];
  bool offline = false;
  int fetches = 0;
  int downloads = 0;

  /// Written to the `.part` file by `downloadRelease`.
  List<int> payload = _validZip();

  /// When set, `downloadRelease` waits on it after writing the `.part` file.
  Completer<void>? gate;

  /// Reports this progress and then fails.
  double? failAfterProgress;

  @override
  Future<List<BackpackRelease>> fetchReleases() async {
    fetches++;
    if (offline) throw DioException(requestOptions: RequestOptions());
    return releases;
  }

  @override
  Future<File> downloadRelease(
    BackpackRelease release, {
    void Function(double progress)? onProgress,
  }) async {
    downloads++;
    final part = await cache.getBackpackPartFile(release.version);
    await part.writeAsBytes(payload);
    onProgress?.call(failAfterProgress ?? 0.5);
    if (failAfterProgress != null) {
      throw DioException(requestOptions: RequestOptions());
    }
    await gate?.future;
    return part;
  }
}

void main() {
  late Directory docs;
  late Directory cacheDir;
  late FirmwareCacheService cache;
  late _FakeRepository repo;

  setUp(() async {
    docs = await Directory.systemTemp.createTemp('backpack_releases_ctrl');
    cacheDir = Directory(p.join(docs.path, 'firmware_cache'))..createSync();
    cache = FirmwareCacheService(documentsDir: docs);
    repo = _FakeRepository(cache);
  });

  tearDown(() => docs.delete(recursive: true));

  File write(String name, {int ageMinutes = 0}) {
    final file = File(p.join(cacheDir.path, name))
      ..writeAsBytesSync(_validZip());
    file.setLastModifiedSync(
      DateTime.now().subtract(Duration(minutes: ageMinutes)),
    );
    return file;
  }

  bool exists(String name) => File(p.join(cacheDir.path, name)).existsSync();

  ProviderContainer containerWith({int limit = 2, String? ip}) {
    final container = ProviderContainer(
      overrides: [
        firmwareCacheServiceProvider.overrideWithValue(cache),
        backpackReleasesRepositoryProvider.overrideWithValue(repo),
        settingsControllerProvider.overrideWith(() => _Settings(limit)),
      ],
    );
    addTearDown(container.dispose);
    container.read(targetIpProvider.notifier).updateIp(ip);
    return container;
  }

  BackpackReleasesController controllerOf(ProviderContainer c) =>
      c.read(backpackReleasesControllerProvider.notifier);

  BackpackReleasesState stateOf(ProviderContainer c) =>
      c.read(backpackReleasesControllerProvider);

  group('load', () {
    test('lists online releases with the newest preselected', () async {
      write('backpack_v1.5.0.zip');
      final c = containerWith();

      await controllerOf(c).load();

      final s = stateOf(c);
      expect(s.releases.map((r) => r.version), ['1.5.9', '1.5.8', '1.5.0']);
      expect(s.selectedVersion, '1.5.9');
      expect(s.cachedVersions, ['1.5.0']);
      expect(s.isOffline, isFalse);
      expect(s.cacheSizeMb, greaterThan(0));
    });

    test('falls back to the cache when the index is unreachable', () async {
      write('backpack_v1.5.8.zip');
      write('backpack_v1.5.0.zip');
      repo.offline = true;
      final c = containerWith();

      await controllerOf(c).load();

      final s = stateOf(c);
      expect(s.isOffline, isTrue);
      expect(s.releases, isEmpty);
      expect(s.cachedVersions, ['1.5.8', '1.5.0']);
      expect(s.selectedVersion, '1.5.8');
      expect(s.error, isNull);
    });

    test(
      'refreshCached reads the cache without touching the network',
      () async {
        final c = containerWith();
        write('backpack_v1.5.9.zip');

        await controllerOf(c).refreshCached();

        expect(stateOf(c).cachedVersions, ['1.5.9']);
        expect(repo.fetches, 0);
      },
    );
  });

  group('download guards', () {
    test('is blocked on the device hotspot', () async {
      final c = containerWith(ip: '10.0.0.1');
      await controllerOf(c).load();

      await controllerOf(c).download('1.5.9');

      expect(stateOf(c).error?.kind, FirmwareManagerErrorKind.onDeviceHotspot);
      expect(repo.downloads, 0);
    });

    test(
      'Backpack at the limit reports cacheFull even with RX/TX room',
      () async {
        write('backpack_v1.5.8.zip');
        write('backpack_v1.5.0.zip');
        final c = containerWith(limit: 2);
        await controllerOf(c).load();

        await controllerOf(c).download('1.5.9');

        expect(stateOf(c).error?.kind, FirmwareManagerErrorKind.cacheFull);
        expect(stateOf(c).downloadProgress, isEmpty);
        expect(repo.downloads, 0);
      },
    );

    test(
      'a full RX/TX cache never blocks or loses files to a Backpack download',
      () async {
        write('expresslrs_v3.5.0.zip', ageMinutes: 30);
        write('expresslrs_v3.4.0.zip', ageMinutes: 20);
        final c = containerWith(limit: 2);
        await controllerOf(c).load();

        await controllerOf(c).download('1.5.9');

        expect(stateOf(c).error, isNull);
        expect(stateOf(c).cachedVersions, ['1.5.9']);
        expect(exists('expresslrs_v3.5.0.zip'), isTrue);
        expect(exists('expresslrs_v3.4.0.zip'), isTrue);
      },
    );

    test(
      're-downloading a cached version at the limit evicts only the oldest Backpack release',
      () async {
        write('backpack_v1.5.0.zip', ageMinutes: 30);
        write('backpack_v1.5.8.zip', ageMinutes: 20);
        write('backpack_v1.5.9.zip', ageMinutes: 10);
        write('expresslrs_v3.5.0.zip', ageMinutes: 60);
        final c = containerWith(limit: 2);
        await controllerOf(c).load();

        await controllerOf(c).download('1.5.9');

        expect(stateOf(c).error, isNull);
        expect(stateOf(c).cachedVersions, ['1.5.9', '1.5.8']);
        expect(exists('backpack_v1.5.0.zip'), isFalse);
        expect(exists('expresslrs_v3.5.0.zip'), isTrue);
      },
    );
  });

  group('download outcomes', () {
    test(
      'commits the package and reports it cached with progress cleared',
      () async {
        final c = containerWith();
        await controllerOf(c).load();

        await controllerOf(c).download('1.5.9');

        final s = stateOf(c);
        expect(s.cachedVersions, ['1.5.9']);
        expect(s.downloadProgress, isEmpty);
        expect(s.error, isNull);
        expect(exists('backpack_v1.5.9.zip'), isTrue);
        expect(exists('backpack_v1.5.9.zip.part'), isFalse);
      },
    );

    test(
      'a drop mid-download is downloadInterrupted, leaves nothing, and a retry recovers',
      () async {
        final c = containerWith();
        await controllerOf(c).load();
        repo.failAfterProgress = 0.4;

        await controllerOf(c).download('1.5.9');

        expect(
          stateOf(c).error?.kind,
          FirmwareManagerErrorKind.downloadInterrupted,
        );
        expect(stateOf(c).cachedVersions, isEmpty);
        expect(stateOf(c).downloadProgress, isEmpty);
        expect(exists('backpack_v1.5.9.zip.part'), isFalse);
        expect(exists('backpack_v1.5.9.zip'), isFalse);

        repo.failAfterProgress = null;
        await controllerOf(c).download('1.5.9');

        expect(stateOf(c).error, isNull);
        expect(stateOf(c).cachedVersions, ['1.5.9']);
      },
    );

    test(
      'a corrupt package is downloadFailed and never enters the cache',
      () async {
        final c = containerWith();
        await controllerOf(c).load();
        repo.payload = [1, 2, 3];

        await controllerOf(c).download('1.5.9');

        expect(stateOf(c).error?.kind, FirmwareManagerErrorKind.downloadFailed);
        expect(stateOf(c).cachedVersions, isEmpty);
        expect(exists('backpack_v1.5.9.zip'), isFalse);
        expect(exists('backpack_v1.5.9.zip.part'), isFalse);
      },
    );
  });

  test(
    'refreshing the cache or reloading never deletes a download in flight',
    () async {
      final c = containerWith();
      await controllerOf(c).load();
      repo.gate = Completer<void>();

      final download = controllerOf(c).download('1.5.9');
      while (!exists('backpack_v1.5.9.zip.part')) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }

      await controllerOf(c).refreshCached();
      await controllerOf(c).load();
      expect(exists('backpack_v1.5.9.zip.part'), isTrue);

      repo.gate!.complete();
      await download;

      expect(stateOf(c).cachedVersions, ['1.5.9']);
      expect(exists('backpack_v1.5.9.zip'), isTrue);
    },
  );

  test('delete removes the cached Backpack zip only', () async {
    write('backpack_v1.5.9.zip');
    write('backpack_v1.5.8.zip');
    write('expresslrs_v3.5.0.zip');
    final c = containerWith();
    await controllerOf(c).refreshCached();

    await controllerOf(c).delete('1.5.9');

    expect(stateOf(c).cachedVersions, ['1.5.8']);
    expect(exists('backpack_v1.5.9.zip'), isFalse);
    expect(exists('expresslrs_v3.5.0.zip'), isTrue);
  });
}
