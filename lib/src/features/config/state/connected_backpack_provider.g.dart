// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connected_backpack_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The Backpack currently reachable on the network, or `null`.
///
/// `ConfigViewModel` is the only writer. RX/TX devices never appear here; they
/// live in `ConfigViewModel.state`.

@ProviderFor(ConnectedBackpack)
final connectedBackpackProvider = ConnectedBackpackProvider._();

/// The Backpack currently reachable on the network, or `null`.
///
/// `ConfigViewModel` is the only writer. RX/TX devices never appear here; they
/// live in `ConfigViewModel.state`.
final class ConnectedBackpackProvider
    extends $NotifierProvider<ConnectedBackpack, BackpackIdentity?> {
  /// The Backpack currently reachable on the network, or `null`.
  ///
  /// `ConfigViewModel` is the only writer. RX/TX devices never appear here; they
  /// live in `ConfigViewModel.state`.
  ConnectedBackpackProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectedBackpackProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectedBackpackHash();

  @$internal
  @override
  ConnectedBackpack create() => ConnectedBackpack();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackpackIdentity? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackpackIdentity?>(value),
    );
  }
}

String _$connectedBackpackHash() => r'35c84d620366124ef45bc824ee1a8c5f545dfb0d';

/// The Backpack currently reachable on the network, or `null`.
///
/// `ConfigViewModel` is the only writer. RX/TX devices never appear here; they
/// live in `ConfigViewModel.state`.

abstract class _$ConnectedBackpack extends $Notifier<BackpackIdentity?> {
  BackpackIdentity? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BackpackIdentity?, BackpackIdentity?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BackpackIdentity?, BackpackIdentity?>,
              BackpackIdentity?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
