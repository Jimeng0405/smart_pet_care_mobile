import 'dart:ui';

import 'package:smart_pet_care/l10n/app_localizations.dart';

// The app's language. The texts live in lib/l10n/app_*.arb.
// Most widgets here are top level functions without a BuildContext ,
// so they read the texts through `tr` instead of AppLocalizations.of(context).
// AppSettings changes the language and rebuilds every page (see app_settings_notifier.dart).
class AppLocale {
  // language code -> name shown in the language picker (always in its own language)
  static const Map<String, String> languages = {
    'en': 'English',
    'zh': '中文',
    'ms': 'Bahasa Melayu',
  };

  static Locale _locale = const Locale('en');
  static AppLocalizations _texts = lookupAppLocalizations(_locale);

  static Locale get locale => _locale;

  // en , zh , ms (also the intl locale for DateFormat)
  static String get code => _locale.languageCode;

  static void set(String code) {
    _locale = Locale(languages.containsKey(code) ? code : 'en');
    _texts = lookupAppLocalizations(_locale);
  }

  // first launch : the phone's language when we have it , otherwise English
  static String deviceLanguage() {
    String code = PlatformDispatcher.instance.locale.languageCode;
    return languages.containsKey(code) ? code : 'en';
  }
}

// exp : Text(tr.login)
AppLocalizations get tr => AppLocale._texts;
