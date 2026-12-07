import 'package:material_ui/material_ui.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/domain/runtime_config_model.dart';
import '../../../config/presentation/config_view_model.dart';
import '../../domain/target_definition.dart';
import '../../utils/device_target_match.dart';
import '../flashing_controller.dart';
import '../target_selectors.dart';

class TargetSelectionCard extends ConsumerWidget {
  const TargetSelectionCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final deviceTypes = ref.watch(availableDeviceTypesProvider);
    final vendors = ref.watch(availableVendorsProvider);
    final frequencies = ref.watch(availableFrequenciesProvider);
    final devices = ref.watch(availableTargetsListProvider);

    final selectedDeviceType = ref.watch(
      flashingControllerProvider.select((s) => s.selectedDeviceType),
    );
    final selectedVendor = ref.watch(
      flashingControllerProvider.select((s) => s.selectedVendor),
    );
    final selectedFrequency = ref.watch(
      flashingControllerProvider.select((s) => s.selectedFrequency),
    );
    final selectedTarget = ref.watch(
      flashingControllerProvider.select((s) => s.selectedTarget),
    );

    // Offer the connected device's target when it's a different product from
    // the one selected, e.g. after moving on to the next receiver.
    final detectedTarget = ref.watch(connectedDeviceTargetProvider);
    final deviceName = ref.watch(
      configViewModelProvider.select((c) => c.value?.effectiveProductName),
    );
    final offerDetected =
        detectedTarget != null &&
        deviceName != null &&
        (selectedTarget == null ||
            !targetMatchesDevice(selectedTarget, deviceName));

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

            // 1. Device Type Dropdown
            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: l10n.deviceTypeLabel),
              initialValue: selectedDeviceType,
              items: deviceTypes.map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),
              onChanged: (value) {
                ref
                    .read(flashingControllerProvider.notifier)
                    .selectDeviceType(value);
              },
            ),
            const SizedBox(height: 16),

            // 2. Vendor Dropdown
            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: l10n.deviceVendorLabel),
              initialValue: selectedVendor,
              items: vendors.map((vendor) {
                return DropdownMenuItem(value: vendor, child: Text(vendor));
              }).toList(),
              onChanged: selectedDeviceType == null
                  ? null
                  : (value) {
                      ref
                          .read(flashingControllerProvider.notifier)
                          .selectVendor(value);
                    },
            ),
            const SizedBox(height: 16),

            // 3. Frequency Dropdown
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: l10n.regulatoryFrequencyLabel,
              ),
              initialValue: selectedFrequency,
              items: frequencies.map((freq) {
                return DropdownMenuItem(value: freq, child: Text(freq));
              }).toList(),
              onChanged: selectedVendor == null
                  ? null
                  : (value) {
                      ref
                          .read(flashingControllerProvider.notifier)
                          .selectFrequency(value);
                    },
            ),
            const SizedBox(height: 16),

            // 4. Device Target Dropdown
            DropdownButtonFormField<TargetDefinition>(
              decoration: InputDecoration(labelText: l10n.deviceTargetLabel),
              initialValue: selectedTarget,
              items: selectedFrequency == null
                  ? []
                  : devices.map((device) {
                      return DropdownMenuItem(
                        value: device,
                        child: Text(
                          '${device.name} ${device.productCode != null ? "(${device.productCode})" : ""}',
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),
              onChanged: selectedFrequency == null
                  ? null
                  : (value) {
                      ref
                          .read(flashingControllerProvider.notifier)
                          .selectTarget(value);
                    },
              isExpanded: true,
            ),
            if (offerDetected) ...[
              const SizedBox(height: 12),
              Text(
                l10n.connectedDeviceTargetHint(detectedTarget.name),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              FilledButton.tonalIcon(
                icon: const Icon(Icons.sync),
                label: Text(l10n.useConnectedDeviceLabel),
                onPressed: () => ref
                    .read(flashingControllerProvider.notifier)
                    .useConnectedDeviceTarget(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
