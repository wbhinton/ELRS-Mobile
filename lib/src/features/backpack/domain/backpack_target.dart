import 'package:freezed_annotation/freezed_annotation.dart';

import '../../config/domain/device_identity.dart';

part 'backpack_target.freezed.dart';

/// Backpack kinds the app can flash today. Adding a kind here is all it takes
/// for the catalog to offer its targets.
const kEnabledBackpackKinds = {
  DeviceKind.txBackpack,
  DeviceKind.vrxBackpack,
  DeviceKind.timerBackpack,
  DeviceKind.aatBackpack,
};

/// One entry of a release's `firmware/hardware/targets.json`.
///
/// [vendorKey] and [targetKey] are the JSON keys that identify the entry;
/// [vendorName] is the human-readable vendor label.
@freezed
abstract class BackpackTarget with _$BackpackTarget {
  const BackpackTarget._();

  const factory BackpackTarget({
    required String vendorKey,
    required String vendorName,
    required DeviceKind kind,
    required String targetKey,
    required String productName,
    required String firmware,
    required String platform,
    required List<String> uploadMethods,
  }) = _BackpackTarget;

  /// True when the app can flash this entry over Wi-Fi: an enabled kind, a
  /// `wifi` upload method (and no `zip`-only packaging), and a platform whose
  /// image encoding the builder supports.
  bool get isSelectable =>
      kEnabledBackpackKinds.contains(kind) &&
      uploadMethods.contains('wifi') &&
      !uploadMethods.contains('zip') &&
      (platform == 'esp8285' || platform.startsWith('esp32'));
}
