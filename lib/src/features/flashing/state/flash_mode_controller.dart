import 'dart:async';

import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../config/presentation/config_view_model.dart';
import '../../config/state/connected_backpack_provider.dart';
import '../domain/flash_mode.dart';
import 'flashing_provider.dart';

part 'flash_mode_controller.g.dart';

/// The mode of the device that is connected right now: RX/TX when the config
/// view model holds a `RuntimeConfig`, Backpack when a Backpack is connected,
/// `null` when neither is.
@Riverpod(keepAlive: true)
FlashMode? connectedFlashMode(Ref ref) {
  if (ref.watch(configViewModelProvider).value != null) return FlashMode.rxTx;
  if (ref.watch(connectedBackpackProvider) != null) return FlashMode.backpack;
  return null;
}

/// Holds the flashing screen's [FlashMode]. It follows the connected device
/// whenever the screen opens or the connected device's family changes while no
/// flash is running; a manual [select] lasts until the next of those, so it
/// only persists while nothing is connected. Never persisted.
@Riverpod(keepAlive: true)
class FlashModeController extends _$FlashModeController {
  static final _log = Logger('FlashModeController');

  @override
  FlashMode build() {
    ref.listen(connectedFlashModeProvider, (previous, next) {
      if (next == null) return;
      // The connected mode can be re-evaluated while a widget is building
      // (the flashing screen's first watch of this provider flushes it), and
      // a provider may not change during a build. Apply the switch just
      // after, against whatever is connected by then.
      Future.microtask(() {
        if (!ref.mounted || ref.read(isFlashingProvider)) return;
        final connected = ref.read(connectedFlashModeProvider);
        if (connected != null) _set(connected, 'auto');
      });
    });
    return FlashMode.rxTx;
  }

  void select(FlashMode mode) => _set(mode, 'manual');

  /// Called when `/flashing` opens.
  void syncToConnectedDevice() {
    final connected = ref.read(connectedFlashModeProvider);
    if (connected != null) _set(connected, 'open');
  }

  void _set(FlashMode mode, String reason) {
    if (state == mode) return;
    _log.info('Flash mode ${state.name} -> ${mode.name} ($reason)');
    state = mode;
  }
}
