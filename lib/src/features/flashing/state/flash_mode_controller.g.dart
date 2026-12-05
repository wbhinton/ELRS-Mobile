// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flash_mode_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The mode of the device that is connected right now: RX/TX when the config
/// view model holds a `RuntimeConfig`, Backpack when a Backpack is connected,
/// `null` when neither is.

@ProviderFor(connectedFlashMode)
final connectedFlashModeProvider = ConnectedFlashModeProvider._();

/// The mode of the device that is connected right now: RX/TX when the config
/// view model holds a `RuntimeConfig`, Backpack when a Backpack is connected,
/// `null` when neither is.

final class ConnectedFlashModeProvider
    extends $FunctionalProvider<FlashMode?, FlashMode?, FlashMode?>
    with $Provider<FlashMode?> {
  /// The mode of the device that is connected right now: RX/TX when the config
  /// view model holds a `RuntimeConfig`, Backpack when a Backpack is connected,
  /// `null` when neither is.
  ConnectedFlashModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectedFlashModeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectedFlashModeHash();

  @$internal
  @override
  $ProviderElement<FlashMode?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FlashMode? create(Ref ref) {
    return connectedFlashMode(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlashMode? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlashMode?>(value),
    );
  }
}

String _$connectedFlashModeHash() =>
    r'4b2876e0361c4f3ab3368655b4df5dc03f987268';

/// Holds the flashing screen's [FlashMode]. It follows the connected device
/// whenever the screen opens or the connected device's family changes while no
/// flash is running; a manual [select] lasts until the next of those, so it
/// only persists while nothing is connected. Never persisted.

@ProviderFor(FlashModeController)
final flashModeControllerProvider = FlashModeControllerProvider._();

/// Holds the flashing screen's [FlashMode]. It follows the connected device
/// whenever the screen opens or the connected device's family changes while no
/// flash is running; a manual [select] lasts until the next of those, so it
/// only persists while nothing is connected. Never persisted.
final class FlashModeControllerProvider
    extends $NotifierProvider<FlashModeController, FlashMode> {
  /// Holds the flashing screen's [FlashMode]. It follows the connected device
  /// whenever the screen opens or the connected device's family changes while no
  /// flash is running; a manual [select] lasts until the next of those, so it
  /// only persists while nothing is connected. Never persisted.
  FlashModeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flashModeControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flashModeControllerHash();

  @$internal
  @override
  FlashModeController create() => FlashModeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlashMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlashMode>(value),
    );
  }
}

String _$flashModeControllerHash() =>
    r'6ba1d01880b97a27847b494c7dc1bb2efeb2df70';

/// Holds the flashing screen's [FlashMode]. It follows the connected device
/// whenever the screen opens or the connected device's family changes while no
/// flash is running; a manual [select] lasts until the next of those, so it
/// only persists while nothing is connected. Never persisted.

abstract class _$FlashModeController extends $Notifier<FlashMode> {
  FlashMode build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FlashMode, FlashMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FlashMode, FlashMode>,
              FlashMode,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
