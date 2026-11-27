// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'screen_wakelock.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(screenWakelock)
final screenWakelockProvider = ScreenWakelockProvider._();

final class ScreenWakelockProvider
    extends $FunctionalProvider<ScreenWakelock, ScreenWakelock, ScreenWakelock>
    with $Provider<ScreenWakelock> {
  ScreenWakelockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'screenWakelockProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$screenWakelockHash();

  @$internal
  @override
  $ProviderElement<ScreenWakelock> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ScreenWakelock create(Ref ref) {
    return screenWakelock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScreenWakelock value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScreenWakelock>(value),
    );
  }
}

String _$screenWakelockHash() => r'af921e71ba0a7e4d48b3f5b04bf1cdada1509d9e';
