import 'package:elrs_mobile/src/localization/app_localizations.dart';

import '../domain/device_identity.dart';

extension DeviceKindText on DeviceKind {
  /// Localised name of this device family for messages and labels.
  String label(AppLocalizations l10n) => switch (this) {
    DeviceKind.rxTx => l10n.deviceKindRxTx,
    DeviceKind.txBackpack => l10n.deviceKindTxBackpack,
    DeviceKind.vrxBackpack => l10n.deviceKindVrxBackpack,
    DeviceKind.timerBackpack => l10n.deviceKindTimerBackpack,
    DeviceKind.aatBackpack => l10n.deviceKindAatBackpack,
  };
}

/// Label for a Backpack of unreported type when [kind] is `null`.
String deviceKindLabel(DeviceKind? kind, AppLocalizations l10n) =>
    kind?.label(l10n) ?? l10n.deviceKindBackpack;
