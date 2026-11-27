import 'package:material_ui/material_ui.dart';

import '../../../../localization/app_localizations.dart';

/// One firmware version in a Firmware Manager list: ready-for-offline marker,
/// then a download button, a progress ring or a delete button.
class FirmwareVersionRow extends StatelessWidget {
  const FirmwareVersionRow({
    super.key,
    required this.version,
    required this.isCached,
    required this.progress,
    required this.onDownload,
    required this.onDelete,
  });

  final String version;
  final bool isCached;

  /// Null when no download is running; zero shows an indeterminate ring.
  final double? progress;
  final VoidCallback onDownload;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListTile(
      title: Text(l10n.firmwareVersionTitle(version)),
      subtitle: isCached ? Text(l10n.readyForOfflineUse) : null,
      leading: Icon(Icons.dns, color: isCached ? Colors.green : Colors.grey),
      trailing: _trailing(),
    );
  }

  Widget _trailing() {
    final progress = this.progress;
    if (progress != null) {
      return SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          value: progress > 0 ? progress : null,
          strokeWidth: 2,
        ),
      );
    }
    if (isCached) {
      return IconButton(
        icon: const Icon(Icons.delete, color: Colors.grey),
        onPressed: onDelete,
      );
    }
    return IconButton(
      icon: const Icon(Icons.cloud_download, color: Colors.blue),
      onPressed: onDownload,
    );
  }
}
