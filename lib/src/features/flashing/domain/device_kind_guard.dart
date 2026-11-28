import '../../config/domain/device_identity.dart';
import 'flash_error.dart';

/// The hard block for flashing [expected] firmware to what is connected, or
/// `null` when nothing is wrong.
///
/// One function decides this for the inline screen text, for
/// `FlashingController.flash` and for the Backpack pre-flight, so they cannot
/// disagree. A Backpack that reported no type ([BackpackIdentity.kind] `null`)
/// is only blocked for RX/TX firmware; for Backpack firmware it is given the
/// benefit of the doubt because its type cannot be compared.
WrongDeviceKind? wrongDeviceKindFor({
  required DeviceKind expected,
  required bool rxTxConnected,
  BackpackIdentity? backpack,
}) {
  if (!expected.isBackpack) {
    if (backpack == null) return null;
    return WrongDeviceKind(expected: expected, found: backpack.kind);
  }

  if (rxTxConnected) {
    return WrongDeviceKind(expected: expected, found: DeviceKind.rxTx);
  }

  final found = backpack?.kind;
  if (found != null && found != expected) {
    return WrongDeviceKind(expected: expected, found: found);
  }
  return null;
}
