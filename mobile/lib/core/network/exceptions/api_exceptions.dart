import 'package:dio/dio.dart';
import 'package:medsyncplus/flavors.dart';

abstract class ApiException extends DioException {
  ApiException(DioException err)
      : super(
          requestOptions: err.requestOptions,
          response: err.response,
          type: err.type,
          error: err.error,
        );

  _getErrorMessageOnDebugType() {
    if (F.isDevelopment) {
      return _getDefaultErrorMessage();
    }
    return _getUserReadableDefaultErrorMessage();
  }

  String get apiErrorMessage {
    return _getErrorMessageOnDebugType();
  }

  @override
  String toString() {
    return apiErrorMessage;
  }

  String _getDefaultErrorMessage();

  String _getUserReadableDefaultErrorMessage();
}

class BadRequestException extends ApiException {
  BadRequestException(super.err);

  @override
  String _getDefaultErrorMessage() {
    return 'Bad Request';
  }

  @override
  String _getUserReadableDefaultErrorMessage() {
    return 'केही गलत भयो। पछि फेरि प्रयास गर्नुहोस्।';
  }
}

class InternalServerErrorException extends ApiException {
  InternalServerErrorException(super.err);

  @override
  String _getDefaultErrorMessage() {
    return 'Internal Server Error';
  }

  @override
  String _getUserReadableDefaultErrorMessage() {
    return 'केही गलत भयो। पछि फेरि प्रयास गर्नुहोस्।';
  }
}

class ConflictException extends ApiException {
  ConflictException(super.err);

  @override
  String _getDefaultErrorMessage() {
    return 'Conflict';
  }

  @override
  String _getUserReadableDefaultErrorMessage() {
    return 'केही गलत भयो। पछि फेरि प्रयास गर्नुहोस्।';
  }
}

class UnauthorizedException extends ApiException {
  UnauthorizedException(super.err);

  @override
  String _getDefaultErrorMessage() {
    return 'Unauthorized';
  }

  @override
  String _getUserReadableDefaultErrorMessage() {
    return 'तपाईको सत्र समाप्त भएको छ। फेरि लग इन गर्नुहोस्।';
  }
}

class NotFoundException extends ApiException {
  NotFoundException(super.err);

  @override
  String _getDefaultErrorMessage() {
    return 'Not Found';
  }

  @override
  String _getUserReadableDefaultErrorMessage() {
    return 'केही गलत भयो। पछि फेरि प्रयास गर्नुहोस्।';
  }
}

class NoInternetConnectionException extends ApiException {
  NoInternetConnectionException(super.err);

  @override
  String _getDefaultErrorMessage() {
    return 'No Internet Connection';
  }

  @override
  String _getUserReadableDefaultErrorMessage() {
    return 'इन्टरनेट कनेक्सन छैन। आफ्नो इन्टरनेट कनेक्सन जाँच गर्नुहोस् र फेरि प्रयास गर्नुहोस्।';
  }
}

class DeadlineExceededException extends ApiException {
  DeadlineExceededException(super.err);

  @override
  String _getDefaultErrorMessage() {
    return 'Deadline Exceeded';
  }

  @override
  String _getUserReadableDefaultErrorMessage() {
    return 'केही गलत भयो। पछि फेरि प्रयास गर्नुहोस्।';
  }
}
