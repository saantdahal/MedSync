import 'package:medsyncplus/config/environment/flavor_config.dart';

class F {
  static Flavor? get appFlavor => FlavorConfig.appFlavor;
  static set appFlavor(Flavor? flavor) => FlavorConfig.appFlavor = flavor;

  static String get name => FlavorConfig.name;

  static String get title => FlavorConfig.title;

  static String get apiBaseUrl => FlavorConfig.apiBaseUrl;

  static bool get isDevelopment => FlavorConfig.isDevelopment;

  static void setFlavor(Flavor flavor) => FlavorConfig.setFlavor(flavor);
}
