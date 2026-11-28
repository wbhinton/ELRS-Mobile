import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:elrs_mobile/src/core/networking/connectivity_service.dart';
import 'package:elrs_mobile/src/core/networking/device_dio.dart';
import 'package:elrs_mobile/src/core/storage/firmware_cache_service.dart';
import 'package:elrs_mobile/src/core/utils/version_utils.dart';
import 'package:elrs_mobile/src/features/backpack/data/backpack_releases_repository.dart';
import 'package:elrs_mobile/src/features/backpack/domain/backpack_release.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeConnectivity extends ConnectivityService {
  @override
  Stream<List<ConnectivityResult>> build() => const Stream.empty();

  @override
  Future<T> withInternetAccess<T>(Future<T> Function() action) => action();
}

class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.respond);

  final ResponseBody Function(RequestOptions options) respond;
  final requests = <Uri>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options.uri);
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _ok(List<int> bytes) => ResponseBody.fromBytes(
  bytes,
  200,
  headers: {
    Headers.contentLengthHeader: ['${bytes.length}'],
  },
);

void main() {
  late Directory docs;
  late FirmwareCacheService cache;

  setUp(() async {
    docs = await Directory.systemTemp.createTemp('backpack_repo_test');
    Directory('${docs.path}/firmware_cache').createSync();
    cache = FirmwareCacheService(documentsDir: docs);
  });

  tearDown(() => docs.delete(recursive: true));

  BackpackReleasesRepository repoWith(_StubAdapter adapter) {
    final dio = Dio()..httpClientAdapter = adapter;
    final container = ProviderContainer(
      overrides: [
        connectivityServiceProvider.overrideWith(_FakeConnectivity.new),
        internetDioProvider.overrideWithValue(dio),
        firmwareCacheServiceProvider.overrideWithValue(cache),
      ],
    );
    addTearDown(container.dispose);
    return container.read(backpackReleasesRepositoryProvider);
  }

  group('fetchReleases', () {
    test('keeps stable tags at or above 1.5.0, newest first', () async {
      final index = File('test/fixtures/backpack/index.json').readAsBytesSync();
      final adapter = _StubAdapter((_) => _ok(index));

      final releases = await repoWith(adapter).fetchReleases();

      expect(releases.first.version, '1.5.9');
      expect(releases.last.version, '1.5.0');
      expect(releases, hasLength(10));
      expect(
        releases.map((r) => r.version),
        isNot(anyOf(contains('1.4.1'), contains('1.6.0-rc1'))),
      );
      expect(releases.first.hash, '437a4f43e02a448ab66ec6520ec55cee4fcb10a6');
      expect(
        adapter.requests.single.toString(),
        'https://artifactory.expresslrs.org/Backpack/index.json',
      );
    });

    test('rejects an index without tags', () async {
      final adapter = _StubAdapter((_) => _ok(utf8.encode('{"branches":{}}')));
      expect(
        repoWith(adapter).fetchReleases(),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('downloadRelease', () {
    const release = BackpackRelease(version: '1.5.9', hash: 'abc123');

    test('streams to the .part file with progress', () async {
      final adapter = _StubAdapter((_) => _ok(List.filled(1000, 7)));
      final progress = <double>[];

      final part = await repoWith(
        adapter,
      ).downloadRelease(release, onProgress: progress.add);

      expect(part.path, endsWith('backpack_v1.5.9.zip.part'));
      expect(part.lengthSync(), 1000);
      expect(progress.last, 1.0);
      expect(
        adapter.requests.single.toString(),
        'https://artifactory.expresslrs.org/Backpack/abc123/firmware.zip',
      );
    });

    test('leaves no .part file when the download fails', () async {
      final adapter = _StubAdapter(
        (_) => ResponseBody.fromBytes(const [], 500),
      );
      final repo = repoWith(adapter);

      await expectLater(
        repo.downloadRelease(release),
        throwsA(isA<DioException>()),
      );
      expect(
        File(
          '${docs.path}/firmware_cache/backpack_v1.5.9.zip.part',
        ).existsSync(),
        isFalse,
      );
    });
  });

  group('compareVersions', () {
    test('orders numerically, not lexically', () {
      expect(compareVersions('1.5.10', '1.5.9'), greaterThan(0));
      expect(compareVersions('v3.5.0', '3.5.0'), 0);
      expect(compareVersions('1.5', '1.5.0'), 0);
      expect(compareVersions(kMinBackpackVersion, '1.4.1'), greaterThan(0));
    });
  });
}
