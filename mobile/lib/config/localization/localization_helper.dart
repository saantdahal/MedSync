import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Helper class for localization utilities
class LocalizationHelper {
  /// Get a translated string by key
  static String translate(String key, [List<String>? args]) {
    if (args != null && args.isNotEmpty) {
      return key.tr(args: args);
    }
    return key.tr();
  }

  /// Get current locale code (e.g., 'en', 'ne')
  static String getCurrentLocale(BuildContext context) {
    return context.locale.languageCode;
  }

  /// Change app language
  static Future<void> changeLanguage(
      BuildContext context, String languageCode) async {
    final locale = Locale(languageCode);
    await context.setLocale(locale);
  }

  /// Get supported locales
  static List<Locale> getSupportedLocales() {
    return const [
      Locale('en'),
      Locale('ne'),
    ];
  }

  /// Check if current language is Nepali
  static bool isNepali(BuildContext context) {
    return context.locale.languageCode == 'ne';
  }

  /// Check if current language is English
  static bool isEnglish(BuildContext context) {
    return context.locale.languageCode == 'en';
  }

  /// Format date based on current locale
  static String formatDate(DateTime date, BuildContext context) {
    final locale = context.locale.languageCode;
    final formatter = DateFormat('dd/MM/yyyy', locale);
    return formatter.format(date);
  }

  /// Format time based on current locale
  static String formatTime(DateTime time, BuildContext context) {
    final locale = context.locale.languageCode;
    final formatter = DateFormat('HH:mm', locale);
    return formatter.format(time);
  }

  /// Format date and time based on current locale
  static String formatDateTime(DateTime dateTime, BuildContext context) {
    final locale = context.locale.languageCode;
    final formatter = DateFormat('dd/MM/yyyy HH:mm', locale);
    return formatter.format(dateTime);
  }

  /// Get language name
  static String getLanguageName(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'English';
      case 'ne':
        return 'नेपाली';
      default:
        return 'Unknown';
    }
  }
}
