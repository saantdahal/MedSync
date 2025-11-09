import 'package:medsyncplus/config/environment/env_config.dart';

enum Flavor {
  development,
  production,
}

class FlavorConfig {
  static Flavor? appFlavor;

  static String get name => appFlavor?.name ?? '';

  static String get title {
    switch (appFlavor) {
      case Flavor.development:
        return '${EnvironmentConfig.appName} (Dev)';
      case Flavor.production:
        return EnvironmentConfig.appName;
      default:
        return EnvironmentConfig.appName;
    }
  }

  static String get apiBaseUrl {
    switch (appFlavor) {
      case Flavor.development:
        return EnvironmentConfig.devApiUrl;
      case Flavor.production:
        return EnvironmentConfig.prodApiUrl;
      default:
        return EnvironmentConfig.devApiUrl;
    }
  }

  static bool get isDevelopment => appFlavor == Flavor.development;
  static bool get isProduction => appFlavor == Flavor.production;

  static void setFlavor(Flavor flavor) {
    appFlavor = flavor;
  }

  static Flavor getFlavor() {
    return appFlavor ?? Flavor.development;
  }
}
