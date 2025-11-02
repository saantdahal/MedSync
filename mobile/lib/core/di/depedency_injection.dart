import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:medsyncplus/core/di/dependency_injection_config.dart';
import 'package:medsyncplus/core/network/api/api_handler.dart';
import 'package:medsyncplus/core/network/interceptors/auth_interceptors.dart';
import 'package:medsyncplus/core/network/interceptors/error_interceptors.dart';
import 'package:medsyncplus/flavors.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
)
Future<void> configureDependencies() async {
  await getIt.init();
}

@module
abstract class AppModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @preResolve
  Future<bool> get getBool => Future.value(true);

  @lazySingleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(
        baseUrl: F.apiBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    dio.interceptors
      ..add(AuthInterceptor())
      ..add(
        ErrorInterceptor(dio),
      );

    if (F.isDevelopment) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestBody: true,
          responseBody: true,
          error: true,
        ),
      );
    }

    return dio;
  }

  @lazySingleton
  ApiHandler get apiHandler => ApiHandler(dio);
}
