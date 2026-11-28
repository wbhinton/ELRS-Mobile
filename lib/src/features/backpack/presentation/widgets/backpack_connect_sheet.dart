import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

import '../../../config/domain/device_identity.dart';
import '../../../config/presentation/device_kind_text.dart';

/// Steps to join the hotspot of a Backpack of [kind], or `null` for kinds the
/// app does not flash yet. Adding a kind to `kEnabledBackpackKinds` requires
/// adding its steps here; a test enforces it.
List<String>? backpackConnectSteps(DeviceKind kind, AppLocalizations l10n) =>
    switch (kind) {
      DeviceKind.txBackpack => [
        l10n.backpackConnectStepTx1,
        l10n.backpackConnectStepTx2,
        l10n.backpackConnectStepTx3,
        l10n.backpackConnectStepTx4,
      ],
      DeviceKind.vrxBackpack => [
        l10n.backpackConnectStepVrx1,
        l10n.backpackConnectStepVrx2,
        l10n.backpackConnectStepVrx3,
        l10n.backpackConnectStepVrx4,
      ],
      DeviceKind.timerBackpack => [
        l10n.backpackConnectStepTimer1,
        l10n.backpackConnectStepTimer2,
        l10n.backpackConnectStepTimer3,
        l10n.backpackConnectStepTimer4,
      ],
      DeviceKind.aatBackpack => [
        l10n.backpackConnectStepAat1,
        l10n.backpackConnectStepAat2,
        l10n.backpackConnectStepAat3,
        l10n.backpackConnectStepAat4,
      ],
      DeviceKind.rxTx => null,
    };

Future<void> showBackpackConnectSheet(BuildContext context, DeviceKind kind) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => BackpackConnectSheet(kind: kind),
  );
}

class BackpackConnectSheet extends StatelessWidget {
  const BackpackConnectSheet({super.key, required this.kind});

  final DeviceKind kind;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final steps = backpackConnectSteps(kind, l10n) ?? const <String>[];
    final theme = Theme.of(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.backpackConnectTitle(kind.label(l10n)),
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            for (final (index, step) in steps.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 12,
                      child: Text(
                        '${index + 1}',
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(step)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
