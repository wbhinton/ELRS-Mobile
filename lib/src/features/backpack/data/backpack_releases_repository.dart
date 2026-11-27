import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/networking/connectivity_service.dart';
import '../../../core/networking/device_dio.dart';
import '../../../core/storage/firmware_cache_service.dart';
import '../../../core/utils/version_utils.dart';
import '../domain/backpack_release.dart';

part 'backpack_releases_repository.g.dart';

final _log = Logger('BackpackReleasesRepository');

const _baseUrl = 'https://artifactory.expresslrs.org/Backpack';
final _releaseTag = RegExp(r'^\d+\.\d+\.\d+$');

class BackpackReleasesRepository {
  BackpackReleasesRepository(this._dio, this._ref, this._cache);

  final Dio _dio;
  final Ref _ref;
  final FirmwareCacheService _cache;

  Future<T> _withInternet<T>(Future<T> Function() action) => _ref
      .read(connectivityServiceProvider.notifier)
      .withInternetAccess(action);

  /// Stable releases at or above [kMinBackpackVersion], newest first. Tags with
  /// a `-` (pre-releases) and the index's `branches` are ignored.
  Future<List<BackpackRelease>> fetchReleases() async {
    try {
      final response = await _withInternet(
        () => _dio.get<String>(
          '$_baseUrl/index.json',
          options: Options(responseType: ResponseType.plain),
        ),
      );
      final decoded = jsonDecode(response.data!);
      final tags = decoded is Map ? decoded['tags'] : null;
      if (tags is! Map) {
        throw const FormatException('Backpack index has no tags');
      }
      final releases = [
        for (final entry in tags.entries)
          if (entry.key is String &&
              entry.value is String &&
              _releaseTag.hasMatch(entry.key as String) &&
              compareVersions(entry.key as String, kMinBackpackVersion) >= 0)
            BackpackRelease(
              version: entry.key as String,
              hash: entry.value as String,
            ),
      ]..sort((a, b) => compareVersions(b.version, a.version));
      return releases;
    } catch (e) {
      _log.warning('Backpack release index unavailable: $e');
      rethrow;
    }
  }

  /// Streams [release]'s `firmware.zip` to its `.part` file in the cache and
  /// returns it for `FirmwareCacheService.commitBackpackDownload`. [onProgress]
  /// receives 0..1 when the server reports a length. A failed download leaves
  /// no `.part` file behind.
  Future<File> downloadRelease(
    BackpackRelease release, {
    void Function(double progress)? onProgress,
  }) async {
    final part = await _cache.getBackpackPartFile(release.version);
    try {
      await _withInternet(
        () => _dio.download(
          '$_baseUrl/${release.hash}/firmware.zip',
          part.path,
          onReceiveProgress: (received, total) {
            if (total > 0) onProgress?.call(received / total);
          },
        ),
      );
      return part;
    } catch (e, st) {
      _log.warning('Backpack ${release.version} download failed', e, st);
      try {
        if (await part.exists()) await part.delete();
      } catch (deleteError, deleteSt) {
        _log.warning(
          'Failed to delete partial download',
          deleteError,
          deleteSt,
        );
      }
      rethrow;
    }
  }
}

@Riverpod(keepAlive: true)
BackpackReleasesRepository backpackReleasesRepository(Ref ref) {
  return BackpackReleasesRepository(
    ref.watch(internetDioProvider),
    ref,
    ref.watch(firmwareCacheServiceProvider),
  );
}
