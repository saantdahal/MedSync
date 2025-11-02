import 'package:medsyncplus/config/app/app_config.dart';

enum Flavor {
  development,
  production,
}

class F {
  static Flavor? appFlavor;

  static String get name => appFlavor?.name ?? '';

  static String get title {
    switch (appFlavor) {
      case Flavor.development:
        return 'MedSyncPlus (Dev)';
      case Flavor.production:
        return 'MedSync';
      default:
        return 'title';
    }
  }

  static String get apiBaseUrl {
    switch (appFlavor) {
      case Flavor.development:
        return AppConfiguration.devApiUrl;
      case Flavor.production:
        return AppConfiguration.prodApiUrl;
      default:
        return AppConfiguration.devApiUrl;
    }
  }

  static bool get isDevelopment => appFlavor == Flavor.development;
}
