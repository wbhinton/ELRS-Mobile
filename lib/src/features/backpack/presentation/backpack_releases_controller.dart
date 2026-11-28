import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/networking/connection_repository.dart';
import '../../../core/storage/firmware_cache_service.dart';
import '../../firmware_manager/presentation/firmware_manager_error.dart';
import '../../flashing/domain/flash_error.dart' show describeFailure;
import '../../settings/presentation/settings_controller.dart';
import '../data/backpack_releases_repository.dart';
import '../domain/backpack_release.dart';

part 'backpack_releases_controller.freezed.dart';
part 'backpack_releases_controller.g.dart';

@freezed
abstract class BackpackReleasesState with _$BackpackReleasesState {
  const factory BackpackReleasesState({
    /// Online releases at or above the minimum, newest first. Empty offline.
    @Default([]) List<BackpackRelease> releases,
    @Default([]) List<String> cachedVersions,

    /// Newest online release, or the newest cached one while offline.
    String? selectedVersion,
    @Default(false) bool isLoading,
    @Default(false) bool isOffline,
    @Default({}) Map<String, double> downloadProgress,

    /// Size of Backpack cache entries only.
    @Default(0.0) double cacheSizeMb,
    FirmwareManagerError? error,
  }) = _BackpackReleasesState;
}

/// Backpack releases for the Firmware Manager tab and the flash form's version
/// selector. The one `maxCachedVersions` limit is applied to Backpack files
/// only, so RX/TX firmware is never counted, blocked or evicted here.
@Riverpod(keepAlive: true)
class BackpackReleasesController extends _$BackpackReleasesController {
  static final _log = Logger('BackpackReleasesController');

  /// Downloads queued or running. `FirmwareCacheService.getCachedBackpackVersions`
  /// deletes every `.part` file it meets, so while this is above zero nothing
  /// else may list the cache: that would destroy the in-flight download.
  int _downloads = 0;

  Future<void> _tail = Future.value();

  @override
  BackpackReleasesState build() => const BackpackReleasesState();

  /// Runs [action] after everything queued before it. A download holds its
  /// turn for its whole duration, so no cache listing queued ahead of it can
  /// overlap the `.part` file it writes.
  Future<T> _exclusive<T>(Future<T> Function() action) {
    final run = _tail.then((_) => action());
    _tail = run.then<void>((_) {}, onError: (_) {});
    return run;
  }

  /// Lists the Backpack cache, or returns null while a download is queued or
  /// running; that download refreshes the state itself when it finishes.
  Future<({List<String> versions, double sizeMb})?> _listCacheIfIdle() async {
    if (_downloads > 0) return null;
    return _exclusive(() async {
      final cache = ref.read(firmwareCacheServiceProvider);
      return (
        versions: await cache.getCachedBackpackVersions(),
        sizeMb: await cache.getBackpackCacheSizeMb(),
      );
    });
  }

  String? _selectionFor(List<String> candidates) {
    final current = state.selectedVersion;
    if (current != null && candidates.contains(current)) return current;
    return candidates.isEmpty ? null : candidates.first;
  }

  /// Lists online releases, falling back to the cached ones when the index is
  /// unreachable.
  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      var releases = <BackpackRelease>[];
      var offline = false;
      try {
        releases = await ref
            .read(backpackReleasesRepositoryProvider)
            .fetchReleases();
      } catch (e) {
        offline = true;
        _log.warning('Backpack releases unavailable, using cache: $e');
      }

      final listing = await _listCacheIfIdle();
      final cached = listing?.versions ?? state.cachedVersions;
      state = state.copyWith(
        isLoading: false,
        isOffline: offline,
        releases: releases,
        cachedVersions: cached,
        cacheSizeMb: listing?.sizeMb ?? state.cacheSizeMb,
        selectedVersion: _selectionFor([
          for (final release in releases) release.version,
          if (offline) ...cached,
        ]),
      );
    } catch (e, st) {
      _log.severe('Failed to load Backpack releases', e, st);
      state = state.copyWith(
        isLoading: false,
        error: FirmwareManagerError(
          FirmwareManagerErrorKind.loadFailed,
          describeFailure(e),
        ),
      );
    }
  }

  void select(String version) {
    state = state.copyWith(selectedVersion: version);
  }

  /// Re-reads the cache only. No network.
  Future<void> refreshCached() async {
    try {
      final listing = await _listCacheIfIdle();
      if (listing == null) return;
      state = state.copyWith(
        cachedVersions: listing.versions,
        cacheSizeMb: listing.sizeMb,
      );
    } catch (e, st) {
      _log.severe('Failed to read the Backpack cache', e, st);
      state = state.copyWith(
        error: FirmwareManagerError(
          FirmwareManagerErrorKind.loadFailed,
          describeFailure(e),
        ),
      );
    }
  }

  /// Evicts the oldest cached Backpack versions beyond [limit], then re-reads
  /// the cache. Queued behind any running download, whose `.part` file the
  /// cache listing would otherwise delete.
  Future<void> evictToLimit(int limit) async {
    await _exclusive(
      () => ref
          .read(firmwareCacheServiceProvider)
          .evictOldestBackpackVersions(limit),
    );
    await refreshCached();
  }

  Future<void> download(String version) async {
    if (ref.read(targetIpProvider) == '10.0.0.1') {
      state = state.copyWith(
        error: const FirmwareManagerError(
          FirmwareManagerErrorKind.onDeviceHotspot,
        ),
      );
      return;
    }
    if (state.downloadProgress.containsKey(version)) return;

    state = state.copyWith(
      downloadProgress: {...state.downloadProgress, version: 0.0},
      error: null,
    );
    _downloads++;
    try {
      await _exclusive(() => _download(version));
    } finally {
      _downloads--;
    }
  }

  Future<void> _download(String version) async {
    final cache = ref.read(firmwareCacheServiceProvider);
    final limit = ref.read(settingsControllerProvider).maxCachedVersions;
    var progressed = false;

    try {
      final cachedBefore = await cache.getCachedBackpackVersions();
      if (cachedBefore.length >= limit && !cachedBefore.contains(version)) {
        _log.info(
          'Backpack cache full: ${cachedBefore.length} of $limit, '
          'refusing $version',
        );
        _finishDownload(
          version,
          error: const FirmwareManagerError(FirmwareManagerErrorKind.cacheFull),
        );
        return;
      }

      final release = state.releases
          .where((r) => r.version == version)
          .firstOrNull;
      if (release == null) {
        throw StateError('Backpack $version is not in the release list');
      }

      final part = await ref
          .read(backpackReleasesRepositoryProvider)
          .downloadRelease(
            release,
            onProgress: (progress) {
              progressed = true;
              state = state.copyWith(
                downloadProgress: {
                  ...state.downloadProgress,
                  version: progress,
                },
              );
            },
          );
      await cache.commitBackpackDownload(version, part);

      final before = await cache.getCachedBackpackVersions();
      await cache.evictOldestBackpackVersions(limit);
      final after = await cache.getCachedBackpackVersions();
      _log.info(
        'Cached Backpack $version: count ${after.length} of $limit, '
        'evicted ${before.where((v) => !after.contains(v)).toList()}',
      );

      _finishDownload(
        version,
        cached: after,
        sizeMb: await cache.getBackpackCacheSizeMb(),
      );
    } catch (e, st) {
      _log.warning('Backpack $version download failed', e, st);
      await _discardPart(cache, version);
      final kind = switch (e) {
        DioException() || SocketException() || HttpException() =>
          progressed
              ? FirmwareManagerErrorKind.downloadInterrupted
              : FirmwareManagerErrorKind.serverUnreachable,
        _ => FirmwareManagerErrorKind.downloadFailed,
      };
      _finishDownload(
        version,
        error: FirmwareManagerError(kind, describeFailure(e)),
      );
    }
  }

  Future<void> _discardPart(FirmwareCacheService cache, String version) async {
    try {
      final part = await cache.getBackpackPartFile(version);
      if (await part.exists()) await part.delete();
    } catch (e, st) {
      _log.warning('Failed to delete partial Backpack download', e, st);
    }
  }

  void _finishDownload(
    String version, {
    List<String>? cached,
    double? sizeMb,
    FirmwareManagerError? error,
  }) {
    state = state.copyWith(
      downloadProgress: {...state.downloadProgress}..remove(version),
      cachedVersions: cached ?? state.cachedVersions,
      cacheSizeMb: sizeMb ?? state.cacheSizeMb,
      error: error,
    );
  }

  Future<void> delete(String version) async {
    try {
      await ref.read(firmwareCacheServiceProvider).deleteBackpackZip(version);
      state = state.copyWith(
        cachedVersions: [
          for (final v in state.cachedVersions)
            if (v != version) v,
        ],
      );
      await refreshCached();
    } catch (e) {
      state = state.copyWith(
        error: FirmwareManagerError(
          FirmwareManagerErrorKind.deleteFailed,
          describeFailure(e),
        ),
      );
    }
  }
}
