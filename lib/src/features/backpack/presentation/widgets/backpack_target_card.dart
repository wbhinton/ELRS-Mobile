import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/domain/device_identity.dart';
import '../../../config/presentation/device_kind_text.dart';
import '../../data/backpack_catalog.dart';
import '../../domain/backpack_target.dart';
import '../backpack_flash_controller.dart';

/// Backpack type, then vendor, then product. Vendors and products come from the
/// selected release's catalog, so they stay disabled until a release is chosen.
class BackpackTargetCard extends ConsumerWidget {
  const BackpackTargetCard({super.key, this.enabled = true});

  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final kind = ref.watch(
      backpackFlashControllerProvider.select((s) => s.selectedKind),
    );
    final vendor = ref.watch(
      backpackFlashControllerProvider.select((s) => s.selectedVendor),
    );
    final target = ref.watch(
      backpackFlashControllerProvider.select((s) => s.selectedTarget),
    );
    final catalog = ref.watch(
      backpackFlashControllerProvider.select((s) => s.catalog),
    );
    final controller = ref.read(backpackFlashControllerProvider.notifier);

    final byVendor = selectableTargetsByVendor(
      catalog.where((t) => t.kind == kind),
    );
    final products = byVendor[vendor] ?? const <BackpackTarget>[];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.developer_board),
                const SizedBox(width: 8),
                Text(
                  l10n.targetSelectionTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<DeviceKind>(
              decoration: InputDecoration(labelText: l10n.backpackTypeLabel),
              initialValue: kind,
              isExpanded: true,
              items: [
                for (final k in kEnabledBackpackKinds)
                  DropdownMenuItem(value: k, child: Text(k.label(l10n))),
              ],
              onChanged: enabled
                  ? (value) {
                      if (value != null) controller.selectKind(value);
                    }
                  : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              key: ValueKey('vendor-$vendor-${byVendor.length}'),
              decoration: InputDecoration(labelText: l10n.deviceVendorLabel),
              initialValue: byVendor.containsKey(vendor) ? vendor : null,
              isExpanded: true,
              items: [
                for (final name in byVendor.keys)
                  DropdownMenuItem(value: name, child: Text(name)),
              ],
              onChanged: enabled && byVendor.isNotEmpty
                  ? controller.selectVendor
                  : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<BackpackTarget>(
              key: ValueKey(
                'target-$vendor-${target?.vendorKey}/${target?.targetKey}',
              ),
              decoration: InputDecoration(labelText: l10n.deviceTargetLabel),
              initialValue: products.contains(target) ? target : null,
              isExpanded: true,
              items: [
                for (final product in products)
                  DropdownMenuItem(
                    value: product,
                    child: Text(
                      product.productName,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: enabled && products.isNotEmpty
                  ? controller.selectTarget
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
