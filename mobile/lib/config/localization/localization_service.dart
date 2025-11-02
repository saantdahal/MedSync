import 'package:shared_preferences/shared_preferences.dart';

class LocalizationService {
  static const String _languageKey = 'app_language';
  static const String _defaultLanguage = 'en';

  /// Save language preference
  static Future<void> saveLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
  }

  /// Get saved language preference
  static Future<String> getSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String? savedLang = prefs.getString(_languageKey) ?? _defaultLanguage;

    // Migrate old 'nep' to 'ne'
    if (savedLang == 'nep') {
      savedLang = 'ne';
      await saveLanguage(savedLang);
    }

    return savedLang;
  }

  /// Clear language preference
  static Future<void> clearLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_languageKey);
  }
}
