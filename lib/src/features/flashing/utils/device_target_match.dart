import '../domain/target_definition.dart';
import 'chip_family.dart';

/// Names a device reports when it has no real product identity. Nothing can
/// be matched against them, and the mismatch guard skips them.
const _genericDeviceNames = {'', 'unknown device', 'elrs device'};

String _normalize(String s) => s.toLowerCase().trim();

/// True when [deviceName] carries no product identity to match on.
bool isGenericDeviceName(String deviceName) =>
    _genericDeviceNames.contains(_normalize(deviceName));

/// The product name a target is compared on, falling back to its display name.
String targetProductName(TargetDefinition target) =>
    target.config['product_name'] as String? ?? target.name;

/// Whether [target] is the product the connected device reports.
///
/// Compares at the product level, not the platform level: many products share
/// one unified firmware target, so only product_name tells them apart. A
/// device with a generic name can't be checked and counts as a match.
bool targetMatchesDevice(TargetDefinition target, String deviceName) {
  if (isGenericDeviceName(deviceName)) return true;
  return _normalize(targetProductName(target)) == _normalize(deviceName);
}

/// The catalog target for the product the connected device reports, or null.
TargetDefinition? findTargetForDevice(
  Iterable<TargetDefinition> targets,
  String deviceName,
) {
  if (isGenericDeviceName(deviceName)) return null;
  final name = _normalize(deviceName);
  for (final t in targets) {
    if (_normalize(t.name) == name ||
        (t.productCode != null && _normalize(t.productCode!) == name)) {
      return t;
    }
  }
  for (final t in targets) {
    if (_normalize(targetProductName(t)) == name) return t;
  }
  return null;
}

/// The connected device's chip family (targets.json `platform` spelling), or
/// null when it can't be told.
///
/// Unified firmware names the chip in its target (`UNIFIED_ESP32_2400_RX`).
/// Older and factory firmware report a per-product name instead, such as a
/// RadioMaster Pocket's `RadioMaster_Zorro_2400_TX`, so the catalog fills the
/// gap: the product the device reports, else the target that used to be
/// called what the device reports (`prior_target_name`). Each of those names
/// belongs to one chip.
String? deviceChipFamily(
  Iterable<TargetDefinition> targets, {
  required String deviceTarget,
  required String deviceProductName,
}) {
  final named = chipFamilyOf(deviceTarget);
  if (named != null) return named;
  final target = _normalize(deviceTarget);
  final match =
      findTargetForDevice(targets, deviceProductName) ??
      targets
          .where(
            (t) =>
                t.priorTargetName != null &&
                _normalize(t.priorTargetName!) == target,
          )
          .firstOrNull;
  return chipFamilyOf(match?.platform);
}
