import 'package:elrs_mobile/src/localization/app_localizations.dart';

import '../../backpack/data/backpack_catalog.dart';
import '../../config/domain/device_identity.dart';
import '../../config/presentation/device_kind_text.dart';

/// One-line description of a connected Backpack for the dashboard status card,
/// e.g. `TX Backpack · ESP8285 · v1.5.6`. The chip and version are left out,
/// with their separator, when the device did not report them.
String backpackIdentityLine(BackpackIdentity identity, AppLocalizations l10n) {
  final target = identity.target;
  final chip = target == null ? null : resolveBackpackChip(target);
  final version = identity.version?.replaceFirst(RegExp(r'^[vV]'), '');

  return [
    deviceKindLabel(identity.kind, l10n),
    ?chip?.toUpperCase(),
    if (version != null && version.isNotEmpty) 'v$version',
  ].join(' · ');
}
