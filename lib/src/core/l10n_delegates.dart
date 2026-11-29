import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;

import '../localization/app_localizations.dart';

/// Localization delegates for the app.
///
/// Use this instead of the generated `AppLocalizations.localizationsDelegates`:
/// gen-l10n (as of Flutter 3.50) still emits the deprecated SDK Material and
/// Cupertino delegates, whose types differ from the ones `material_ui` and
/// `cupertino_ui` widgets look up. With the generated list, every non-English
/// locale fails with "No MaterialLocalizations found".
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
];

/// Languages a phone may report under another code than the app's.
/// Norwegian is reported as `no` (generic) or `nn` (Nynorsk) as well as `nb`
/// (Bokmål), and the app's Norwegian translation is Bokmål. Older Android
/// versions report Indonesian under its legacy code `in`.
///
/// Android only keeps `no`/`nn` first in the list if the APK has resources
/// for them; see `android/app/src/main/res/values-nn/locale_marker.xml`.
const _languageAliases = {'no': 'nb', 'nn': 'nb', 'in': 'id'};

/// Picks the app language from the phone's preferred languages, in order.
///
/// Matches on language alone (regional variants such as `pt-BR` use the
/// app's `pt`), after mapping [_languageAliases]. When none of the phone's
/// languages is translated, falls back to English rather than Flutter's
/// default of the first supported locale, which is Czech.
Locale resolveAppLocale(List<Locale>? preferred, Iterable<Locale> supported) {
  final byLanguage = {for (final l in supported) l.languageCode: l};
  for (final locale in preferred ?? const <Locale>[]) {
    final language =
        _languageAliases[locale.languageCode] ?? locale.languageCode;
    final match = byLanguage[language];
    if (match != null) return match;
  }
  return byLanguage['en'] ?? supported.first;
}
