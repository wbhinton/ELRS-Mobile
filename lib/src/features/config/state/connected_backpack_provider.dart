import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/device_identity.dart';

part 'connected_backpack_provider.g.dart';

/// The Backpack currently reachable on the network, or `null`.
///
/// `ConfigViewModel` is the only writer. RX/TX devices never appear here; they
/// live in `ConfigViewModel.state`.
@Riverpod(keepAlive: true)
class ConnectedBackpack extends _$ConnectedBackpack {
  static final _log = Logger('ConnectedBackpack');

  @override
  BackpackIdentity? build() => null;

  void set(BackpackIdentity identity) {
    if (state == identity) return;
    _log.info('Backpack connected at ${identity.ip}');
    state = identity;
  }

  void clear() {
    if (!ref.mounted || state == null) return;
    _log.info('Backpack cleared');
    state = null;
  }
}
