import 'package:elrs_mobile/src/localization/app_localizations.dart';

import '../../config/domain/device_identity.dart';
import '../../config/presentation/device_kind_text.dart';
import '../domain/flash_error.dart';
import '../utils/local_firmware.dart';
import '../utils/device_target_match.dart';
import 'regulatory_domain_text.dart';

export '../domain/flash_error.dart';

extension FlashErrorText on FlashError {
  /// Localised headline for this error. Any [FlashError.detail] is shown
  /// separately, untranslated.
  String message(AppLocalizations l10n) => switch (this) {
    NoTargetSelected() => l10n.flashErrorNoTarget,
    NoVersionSelected() => l10n.flashErrorNoVersion,
    NoDeviceConnected() => l10n.flashErrorNoDevice,
    NoBindPhrase() => l10n.noBindPhraseMessage,
    ChipMismatch(:final deviceChip, :final targetChip) =>
      l10n.flashErrorChipMismatch(
        targetChip.toUpperCase(),
        deviceChip.toUpperCase(),
      ),
    DomainNotInVersion(:final domain) => l10n.flashErrorDomainNeedsVersion(
      domain.label(l10n),
      domain.minVersion ?? '',
    ),
    OfflineMissingFiles(duringFlash: true) => l10n.flashErrorOfflineFlash,
    OfflineMissingFiles(duringFlash: false) => l10n.flashErrorOfflineDownload,
    FlashFailed() => l10n.flashErrorFlashFailed,
    FlashUnconfirmed() => l10n.flashErrorUnconfirmed,
    DownloadFailed() => l10n.flashErrorDownloadFailed,
    DeviceAddressMissing() => l10n.flashErrorDeviceAddressMissing,
    InvalidFirmwareImage() => l10n.flashErrorInvalidImage,
    ImageRejectedByDevice() => l10n.flashErrorWrongMagicByte,
    ImageTooLargeForDevice() => l10n.flashErrorNotEnoughSpace,
    UploadInterrupted() => l10n.flashErrorUploadInterrupted,
    LocalFirmwareUnreadable() => l10n.localFirmwareUnreadable,
    LocalFirmwareRejected(
      :final problem,
      :final imageChip,
      :final deviceChip,
    ) =>
      switch (problem) {
        LocalFirmwareProblem.empty => l10n.localFirmwareEmpty,
        LocalFirmwareProblem.tooLarge => l10n.localFirmwareTooLarge(
          maxLocalFirmwareBytes ~/ (1024 * 1024),
        ),
        LocalFirmwareProblem.notEspImage => l10n.localFirmwareNotEspImage,
        LocalFirmwareProblem.mergedImage => l10n.localFirmwareMergedImage,
        LocalFirmwareProblem.gzipNotSupported =>
          l10n.localFirmwareGzipNotSupported,
        LocalFirmwareProblem.chipMismatch => l10n.localFirmwareChipMismatch(
          (imageChip ?? '?').toUpperCase(),
          (deviceChip ?? '?').toUpperCase(),
        ),
      },
    WrongDeviceKind(:final expected, :final found) => switch ((
      expected,
      found,
    )) {
      (DeviceKind.rxTx, _) => l10n.flashErrorRxTxFirmwareOnBackpack(
        deviceKindLabel(found, l10n),
      ),
      (_, DeviceKind.rxTx) => l10n.flashErrorBackpackFirmwareOnRxTx,
      _ => l10n.flashErrorWrongBackpackType(
        deviceKindLabel(found, l10n),
        expected.label(l10n),
      ),
    },
  };
}

/// Body of the target mismatch dialog. Names the product the device reports
/// and the selected one when they are known and differ; otherwise (a generic
/// device name, or the device itself rejected an upload whose names matched)
/// explains without them.
String targetMismatchText(
  AppLocalizations l10n, {
  String? deviceProduct,
  String? selectedProduct,
}) {
  final device = deviceProduct?.trim();
  final selected = selectedProduct?.trim();
  if (device == null ||
      selected == null ||
      selected.isEmpty ||
      isGenericDeviceName(device) ||
      device.toLowerCase() == selected.toLowerCase()) {
    return l10n.targetMismatchUnnamedMessage;
  }
  return l10n.targetMismatchNamedMessage(device, selected);
}
