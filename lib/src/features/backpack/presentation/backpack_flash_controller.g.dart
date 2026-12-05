// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backpack_flash_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Flashes a Backpack from a cached release. Bind phrase, Wi-Fi and interval
/// are read from the active profile when the flash runs, never from this
/// state, so the RX/TX form and this one always agree.

@ProviderFor(BackpackFlashController)
final backpackFlashControllerProvider = BackpackFlashControllerProvider._();

/// Flashes a Backpack from a cached release. Bind phrase, Wi-Fi and interval
/// are read from the active profile when the flash runs, never from this
/// state, so the RX/TX form and this one always agree.
final class BackpackFlashControllerProvider
    extends $NotifierProvider<BackpackFlashController, BackpackFlashState> {
  /// Flashes a Backpack from a cached release. Bind phrase, Wi-Fi and interval
  /// are read from the active profile when the flash runs, never from this
  /// state, so the RX/TX form and this one always agree.
  BackpackFlashControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backpackFlashControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backpackFlashControllerHash();

  @$internal
  @override
  BackpackFlashController create() => BackpackFlashController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackpackFlashState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackpackFlashState>(value),
    );
  }
}

String _$backpackFlashControllerHash() =>
    r'ff0e4ac58d74ebebc4feb7203266ec6429822ae0';

/// Flashes a Backpack from a cached release. Bind phrase, Wi-Fi and interval
/// are read from the active profile when the flash runs, never from this
/// state, so the RX/TX form and this one always agree.

abstract class _$BackpackFlashController extends $Notifier<BackpackFlashState> {
  BackpackFlashState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BackpackFlashState, BackpackFlashState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BackpackFlashState, BackpackFlashState>,
              BackpackFlashState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
