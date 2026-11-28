import 'package:elrs_mobile/src/localization/app_localizations.dart';

import '../../flashing/presentation/flash_error_text.dart';

extension BackpackFlashErrorText on FlashError {
  /// Like [FlashErrorText.message], except an unconfirmed flash tells the pilot
  /// how to check a Backpack, whose hotspot is not the RX/TX one.
  String backpackMessage(AppLocalizations l10n) => switch (this) {
    FlashUnconfirmed() => l10n.backpackFlashErrorUnconfirmed,
    _ => message(l10n),
  };
}
