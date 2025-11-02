// ignore_for_file: constant_identifier_names

enum AppRoute {
  Splash,
}

extension AppRouteExt on AppRoute {
  String get name {
    switch (this) {
      case AppRoute.Splash:
        return 'Splash';
    }
  }

  String asPath() {
    switch (this) {
      case AppRoute.Splash:
        return '/';
    }
  }
}
