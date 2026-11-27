// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backpack_releases_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Backpack releases for the Firmware Manager tab and the flash form's version
/// selector. The one `maxCachedVersions` limit is applied to Backpack files
/// only, so RX/TX firmware is never counted, blocked or evicted here.

@ProviderFor(BackpackReleasesController)
final backpackReleasesControllerProvider =
    BackpackReleasesControllerProvider._();

/// Backpack releases for the Firmware Manager tab and the flash form's version
/// selector. The one `maxCachedVersions` limit is applied to Backpack files
/// only, so RX/TX firmware is never counted, blocked or evicted here.
final class BackpackReleasesControllerProvider
    extends
        $NotifierProvider<BackpackReleasesController, BackpackReleasesState> {
  /// Backpack releases for the Firmware Manager tab and the flash form's version
  /// selector. The one `maxCachedVersions` limit is applied to Backpack files
  /// only, so RX/TX firmware is never counted, blocked or evicted here.
  BackpackReleasesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backpackReleasesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backpackReleasesControllerHash();

  @$internal
  @override
  BackpackReleasesController create() => BackpackReleasesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackpackReleasesState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackpackReleasesState>(value),
    );
  }
}

String _$backpackReleasesControllerHash() =>
    r'cf9f2bd1b6fa8e4156cf161ff7b78935c486c5eb';

/// Backpack releases for the Firmware Manager tab and the flash form's version
/// selector. The one `maxCachedVersions` limit is applied to Backpack files
/// only, so RX/TX firmware is never counted, blocked or evicted here.

abstract class _$BackpackReleasesController
    extends $Notifier<BackpackReleasesState> {
  BackpackReleasesState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BackpackReleasesState, BackpackReleasesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BackpackReleasesState, BackpackReleasesState>,
              BackpackReleasesState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
