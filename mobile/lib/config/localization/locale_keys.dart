import 'dart:ui';

abstract class LocaleKeys {
  static const String localizationAssetsPath = 'assets/translations';
  static const String en = 'en';
  static const String ne = 'ne';

  static const Locale enLocale = Locale(en);
  static const Locale neLocale = Locale(ne);

  static const List<Locale> supportedLocales = [enLocale, neLocale];

  static const fallbackLocale = enLocale;
}
