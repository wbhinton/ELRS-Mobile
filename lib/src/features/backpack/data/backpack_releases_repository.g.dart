// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backpack_releases_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(backpackReleasesRepository)
final backpackReleasesRepositoryProvider =
    BackpackReleasesRepositoryProvider._();

final class BackpackReleasesRepositoryProvider
    extends
        $FunctionalProvider<
          BackpackReleasesRepository,
          BackpackReleasesRepository,
          BackpackReleasesRepository
        >
    with $Provider<BackpackReleasesRepository> {
  BackpackReleasesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backpackReleasesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backpackReleasesRepositoryHash();

  @$internal
  @override
  $ProviderElement<BackpackReleasesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BackpackReleasesRepository create(Ref ref) {
    return backpackReleasesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackpackReleasesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackpackReleasesRepository>(value),
    );
  }
}

String _$backpackReleasesRepositoryHash() =>
    r'54ef533cc612f9a3f9113715d0e0d47709ce345f';
