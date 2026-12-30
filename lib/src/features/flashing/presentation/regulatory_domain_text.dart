import 'package:elrs_mobile/src/localization/app_localizations.dart';

import '../utils/regulatory_domain.dart';

extension SubGhzDomainText on SubGhzDomain {
  String label(AppLocalizations l10n) => switch (this) {
    SubGhzDomain.au915 => l10n.regDomainAu915,
    SubGhzDomain.fcc915 => l10n.regDomainFcc915,
    SubGhzDomain.eu868 => l10n.regDomainEu868,
    SubGhzDomain.in866 => l10n.regDomainIn866,
    SubGhzDomain.au433 => l10n.regDomainAu433,
    SubGhzDomain.eu433 => l10n.regDomainEu433,
    SubGhzDomain.us433 => l10n.regDomainUs433,
    SubGhzDomain.us433w => l10n.regDomainUs433Wide,
    SubGhzDomain.th920 => l10n.regDomainTh920,
    SubGhzDomain.br915 => l10n.regDomainBr915,
  };
}
