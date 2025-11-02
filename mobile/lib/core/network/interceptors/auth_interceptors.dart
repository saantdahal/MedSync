// ignore_for_file: unnecessary_null_comparison
import 'package:dio/dio.dart';
import 'package:medsyncplus/config/app/app_config.dart';
import 'package:medsyncplus/core/network/exceptions/api_exceptions.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.extra.containsKey(AppConfiguration.authRequiredLabelKey) &&
        options.extra[AppConfiguration.authRequiredLabelKey] == false) {
      return handler.next(options);
    }

    // ignore: prefer_const_declarations
    final String accessToken = "Any_TOKEN";
    if (accessToken == null) {
      throw UnauthorizedException(
        DioException(
          requestOptions: options,
          response: Response(
            requestOptions: options,
            statusCode: 401,
            statusMessage: 'Unauthorized',
            data: {'message': 'unauthorized_access'},
          ),
        ),
      );
    }

    final token = 'Bearer $accessToken';
    options.headers['Authorization'] = token;

    super.onRequest(options, handler);
  }
}
