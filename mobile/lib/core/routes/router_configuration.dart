import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medsyncplus/core/routes/app_routes.dart';
import 'package:medsyncplus/features/presentation/screen/splash/splash_screen.dart';

class RouterConfiguration {
  factory RouterConfiguration() => _instance;
  RouterConfiguration._internal() {}
  static final RouterConfiguration _instance = RouterConfiguration._internal();
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static GoRouter get router => _router;

  static final _router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        name: AppRoute.Splash.name,
        path: AppRoute.Splash.asPath(),
        builder: (context, state) => const SplashScreen(),
      ),
    ],
  );
}
