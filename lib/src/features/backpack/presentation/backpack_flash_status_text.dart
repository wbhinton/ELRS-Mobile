import 'package:elrs_mobile/src/localization/app_localizations.dart';

import 'backpack_flash_controller.dart';

extension BackpackFlashStatusText on BackpackFlashStatus {
  /// True while the image is being prepared or sent, when nothing the flash
  /// depends on may change.
  bool get isInProgress => switch (this) {
    BackpackFlashStatus.unpacking ||
    BackpackFlashStatus.building ||
    BackpackFlashStatus.uploading ||
    BackpackFlashStatus.finalizing => true,
    BackpackFlashStatus.idle ||
    BackpackFlashStatus.success ||
    BackpackFlashStatus.error ||
    BackpackFlashStatus.awaitingConfirmation => false,
  };

  /// Name of the phase for the progress bar. Empty outside [isInProgress].
  String phaseLabel(AppLocalizations l10n) => switch (this) {
    BackpackFlashStatus.unpacking => l10n.flashingStatusUnpacking,
    BackpackFlashStatus.building => l10n.flashingStatusBuilding,
    BackpackFlashStatus.uploading => l10n.flashingStatusUploading,
    BackpackFlashStatus.finalizing => l10n.flashingStatusFinalizing,
    _ => '',
  };
}
