import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/networking/native_network_service.dart';

/// Steps for connecting the phone to a receiver or transmitter over WiFi.
List<String> connectHelpSteps(AppLocalizations l10n) => [
  l10n.connectHelpStep1,
  l10n.connectHelpStep2,
  l10n.connectHelpStep3,
  l10n.connectHelpStep4,
];

/// Opens the phone's WiFi picker, or says how to get there if it can't.
Future<void> openWifiSettings(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final message = AppLocalizations.of(context)!.wifiSettingsUnavailable;
  final opened = await ref
      .read(nativeNetworkServiceProvider)
      .openWifiSettings();
  if (!opened) {
    messenger?.showSnackBar(SnackBar(content: Text(message)));
  }
}

Future<void> showConnectHelpSheet(
  BuildContext context, {
  required VoidCallback onEnterIp,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => ConnectHelpSheet(onEnterIp: onEnterIp),
  );
}

/// What to do when no device is found: how to put it in WiFi mode, home WiFi
/// versus the device's hotspot, and the manual IP fallback, with shortcuts to
/// the WiFi settings (Android) and the IP dialog.
class ConnectHelpSheet extends ConsumerWidget {
  const ConnectHelpSheet({super.key, required this.onEnterIp});

  final VoidCallback onEnterIp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final canOpenWifi = ref
        .watch(nativeNetworkServiceProvider)
        .canOpenWifiSettings;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.connectHelpTitle, style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            for (final (index, step) in connectHelpSteps(l10n).indexed)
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
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (canOpenWifi)
                  FilledButton.tonalIcon(
                    onPressed: () => openWifiSettings(context, ref),
                    icon: const Icon(Icons.wifi),
                    label: Text(l10n.wifiSettingsLabel),
                  ),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    onEnterIp();
                  },
                  icon: const Icon(Icons.edit),
                  label: Text(l10n.enterIpAddressLabel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
