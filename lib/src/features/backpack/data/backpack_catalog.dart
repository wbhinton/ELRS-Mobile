import '../../flashing/utils/chip_family.dart';
import '../../config/domain/device_identity.dart';
import '../domain/backpack_target.dart';

final _kindsByCatalogKey = {
  for (final kind in DeviceKind.values)
    if (kind.catalogKey != null) kind.catalogKey!: kind,
};

/// Parses a release `targets.json` into a flat list of targets.
///
/// Unknown category keys (anything that is not a [DeviceKind] catalog key) and
/// entries missing `product_name`, `firmware` or `platform` are skipped, so a
/// future upstream layout change degrades to fewer targets instead of failing.
List<BackpackTarget> parseBackpackCatalog(Map<String, dynamic> json) {
  final targets = <BackpackTarget>[];
  json.forEach((vendorKey, vendorValue) {
    if (vendorValue is! Map) return;
    final vendorName = vendorValue['name'];
    vendorValue.forEach((categoryKey, category) {
      final kind = _kindsByCatalogKey[categoryKey];
      if (kind == null || category is! Map) return;
      category.forEach((targetKey, entry) {
        if (entry is! Map) return;
        final productName = entry['product_name'];
        final firmware = entry['firmware'];
        final platform = entry['platform'];
        if (productName is! String ||
            firmware is! String ||
            platform is! String) {
          return;
        }
        final methods = entry['upload_methods'];
        targets.add(
          BackpackTarget(
            vendorKey: vendorKey,
            vendorName: vendorName is String ? vendorName : vendorKey,
            kind: kind,
            targetKey: targetKey as String,
            productName: productName,
            firmware: firmware,
            platform: platform,
            uploadMethods: methods is List
                ? [
                    for (final m in methods)
                      if (m is String) m,
                  ]
                : const [],
          ),
        );
      });
    });
  });
  return targets;
}

/// Selectable targets grouped by vendor name. Vendors and the products inside
/// each vendor are sorted alphabetically (case-insensitive).
Map<String, List<BackpackTarget>> selectableTargetsByVendor(
  Iterable<BackpackTarget> catalog,
) {
  final byVendor = <String, List<BackpackTarget>>{};
  for (final target in catalog.where((t) => t.isSelectable)) {
    byVendor.putIfAbsent(target.vendorName, () => []).add(target);
  }
  for (final products in byVendor.values) {
    products.sort(
      (a, b) =>
          a.productName.toLowerCase().compareTo(b.productName.toLowerCase()),
    );
  }
  final vendors = byVendor.keys.toList()
    ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  return {for (final vendor in vendors) vendor: byVendor[vendor]!};
}

/// Chip family of the Backpack firmware named [target] (the device-reported
/// `target`, e.g. `ESP_TX_BACKPACK`), or `null` when it cannot be told.
///
/// Tries, in order: the [catalog] (when every entry with that firmware agrees
/// on one platform), the chip named in [target], and the upstream `ESP_`
/// prefix, which every release so far builds for the ESP8285.
String? resolveBackpackChip(
  String target, {
  Iterable<BackpackTarget>? catalog,
}) {
  final wanted = target.toUpperCase();
  if (catalog != null) {
    final platforms = {
      for (final t in catalog)
        if (t.firmware.toUpperCase() == wanted) t.platform,
    };
    if (platforms.length == 1) return platforms.single;
  }
  final named = chipFamilyOf(target);
  if (named != null) return named;
  if (wanted.startsWith('ESP_')) return 'esp8285';
  return null;
}
