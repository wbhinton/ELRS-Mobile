// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_firmware_source.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(localFirmwareSource)
final localFirmwareSourceProvider = LocalFirmwareSourceProvider._();

final class LocalFirmwareSourceProvider
    extends
        $FunctionalProvider<
          LocalFirmwareSource,
          LocalFirmwareSource,
          LocalFirmwareSource
        >
    with $Provider<LocalFirmwareSource> {
  LocalFirmwareSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localFirmwareSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localFirmwareSourceHash();

  @$internal
  @override
  $ProviderElement<LocalFirmwareSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LocalFirmwareSource create(Ref ref) {
    return localFirmwareSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalFirmwareSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalFirmwareSource>(value),
    );
  }
}

String _$localFirmwareSourceHash() =>
    r'396fd1154a83ba1d23fe476d637f6468d6fb50bf';
