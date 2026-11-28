import 'package:material_ui/material_ui.dart';

import '../../../../localization/app_localizations.dart';
import '../firmware_manager_error.dart';

/// The red strip a Firmware Manager tab shows above its version list.
class FirmwareManagerErrorStrip extends StatelessWidget {
  const FirmwareManagerErrorStrip({super.key, required this.error});

  final FirmwareManagerError error;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      color: Colors.red.withValues(alpha: 0.1),
      width: double.infinity,
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Text(
            error.message(l10n),
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
          if (error.detail != null) ...[
            const SizedBox(height: 4),
            SelectableText(
              error.detail!,
              style: TextStyle(color: Colors.red.shade200, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
