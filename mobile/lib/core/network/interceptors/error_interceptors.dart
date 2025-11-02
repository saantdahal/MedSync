import 'package:dio/dio.dart';
import 'package:medsyncplus/core/network/exceptions/api_exceptions.dart';

//This Interceptor will be used to handle all the errors that are coming from the API
//and will throw the respective exceptions.
class ErrorInterceptor extends Interceptor {
  final Dio dio;
  ErrorInterceptor(this.dio);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw DeadlineExceededException(err);
      case DioExceptionType.badResponse:
        switch (err.response?.statusCode) {
          case 400:
            throw BadRequestException(err);
          case 401:
          case 403:
            _handleError401(err);
            break;
          case 404:
            throw NotFoundException(err);
          case 409:
            throw ConflictException(err);
          case 500:
            throw InternalServerErrorException(err);
          default:
        }
        break;
      case DioExceptionType.cancel:
        break;
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
      case DioExceptionType.badCertificate:
        throw NoInternetConnectionException(err);
    }

    return handler.next(err);
  }

  void _handleError401(DioException err) {
    // Here we can also implement the logic to obtain the refresh Token and then retry the request
    throw UnauthorizedException(err);
  }
}
