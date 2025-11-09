import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:medsyncplus/config/environment/flavor_config.dart';
import 'package:medsyncplus/flavors.dart';

class EnvironmentConfig {
  static const String _envFile = '.env';

  // Environment keys
  static const String devApiUrlKey = 'DEV_API_URL';
  static const String prodApiUrlKey = 'PROD_API_URL';
  static const String authRequiredLabelKeyConst = 'AUTH_REQUIRED_LABEL_KEY';
  static const String appNameKey = 'APP_NAME';
  static const String appVersionKey = 'APP_VERSION';
  static const String enableLoggingKey = 'ENABLE_LOGGING';
  static const String firebaseProjectIdKey = 'FIREBASE_PROJECT_ID';
  static const String firebaseApiKeyKey = 'FIREBASE_API_KEY';
  static const String firebaseMessagingSenderIdKey =
      'FIREBASE_MESSAGING_SENDER_ID';
  static const String firebaseAppIdKey = 'FIREBASE_APP_ID';

  // Default values
  static const String _defaultDevApiUrl =
      'https://api-dev.medsyncplus.com/api/v1';
  static const String _defaultProdApiUrl = 'https://api.medsyncplus.com/api/v1';
  static const String _defaultAuthRequiredLabelKey = 'authRequired';
  static const String _defaultAppName = 'MedSyncPlus';
  static const String _defaultAppVersion = '1.0.0';
  static const bool _defaultEnableLogging = true;

  static Future<void> initialize() async {
    try {
      await dotenv.load(fileName: _envFile);
      debugPrint('Environment variables loaded successfully');
    } catch (e) {
      debugPrint('Failed to load .env file: $e. Using default values.');
    }
  }

  // API URLs
  static String get devApiUrl => dotenv.env[devApiUrlKey] ?? _defaultDevApiUrl;
  static String get prodApiUrl =>
      dotenv.env[prodApiUrlKey] ?? _defaultProdApiUrl;
  static String get apiBaseUrl => F.isDevelopment ? devApiUrl : prodApiUrl;

  // App Configuration
  static String get authRequiredLabelKey =>
      dotenv.env[authRequiredLabelKeyConst] ?? _defaultAuthRequiredLabelKey;
  static String get appName => dotenv.env[appNameKey] ?? _defaultAppName;
  static String get appVersion =>
      dotenv.env[appVersionKey] ?? _defaultAppVersion;
  static bool get enableLogging {
    final value = dotenv.env[enableLoggingKey];
    return value != null
        ? value.toLowerCase() == 'true'
        : _defaultEnableLogging;
  }

  // Firebase Configuration
  static String? get firebaseProjectId => dotenv.env[firebaseProjectIdKey];
  static String? get firebaseApiKey => dotenv.env[firebaseApiKeyKey];
  static String? get firebaseMessagingSenderId =>
      dotenv.env[firebaseMessagingSenderIdKey];
  static String? get firebaseAppId => dotenv.env[firebaseAppIdKey];

  // Environment checks
  static bool get isProduction => F.appFlavor == Flavor.production;
  static bool get isDevelopment => F.appFlavor == Flavor.development;
  static String get currentFlavor => F.name;

  // Debug helpers
  static void printAllEnvVars() {
    if (kDebugMode) {
      debugPrint('=== Environment Configuration ===');
      debugPrint('Flavor: $currentFlavor');
      debugPrint('API Base URL: $apiBaseUrl');
      debugPrint('App Name: $appName');
      debugPrint('App Version: $appVersion');
      debugPrint('Enable Logging: $enableLogging');
      debugPrint('Firebase Project ID: $firebaseProjectId');
      debugPrint('================================');
    }
  }

  // Validation
  static bool get isValidConfig {
    // Check if essential configs are available
    return apiBaseUrl.isNotEmpty && appName.isNotEmpty;
  }
}
