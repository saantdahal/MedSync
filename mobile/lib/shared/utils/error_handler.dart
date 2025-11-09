import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:medsyncplus/shared/utils/logger.dart';

class AppErrorHandler {
  static void setupErrorHandling() {
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      _handleError(details.exception, details.stack);
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      _handleError(error, stack);
      return true;
    };
  }

  static void _handleError(Object error, StackTrace? stack) {
    AppLogger.error('Unhandled error', error, stack);

    // In production, you might want to send this to a crash reporting service
    // like Sentry, Firebase Crashlytics, etc.
  }

  static Future<T> runZonedGuarded<T>(
    FutureOr<T> Function() body,
    void Function(Object error, StackTrace stackTrace) onError,
  ) {
    return runZonedGuarded(
      body,
      (error, stackTrace) {
        _handleError(error, stackTrace);
        onError(error, stackTrace);
      },
    );
  }
}

class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic details;

  AppException(this.message, {this.code, this.details});

  @override
  String toString() =>
      'AppException: $message${code != null ? ' (code: $code)' : ''}';
}

class NetworkException extends AppException {
  NetworkException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}

class ValidationException extends AppException {
  ValidationException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}
