// Copyright (C) 2026  Weston Hinton [wbhinton@gmail.com]
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.

import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

import '../../utils/local_firmware.dart';

/// Asks the pilot to confirm flashing a local [firmware] file as it is.
/// Resolves to true when they choose Flash.
Future<bool?> showLocalFirmwareConfirmDialog(
  BuildContext context,
  LocalFirmware firmware,
) {
  final l10n = AppLocalizations.of(context)!;
  final summary = l10n.localFlashFileSummary(
    firmware.name,
    (firmware.bytes.length / 1024).ceil(),
    firmware.chip?.toUpperCase() ?? l10n.localFlashChipUnknown,
  );

  return showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(
        l10n.localFlashConfirmTitle,
        style: const TextStyle(color: Colors.orange),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(summary, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(l10n.localFlashConfirmMessage),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(l10n.cancelLabel.toUpperCase()),
        ),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: Colors.red),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(l10n.flashingButtonLabel.toUpperCase()),
        ),
      ],
    ),
  );
}
