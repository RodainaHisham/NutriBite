import 'package:dio/dio.dart';


class AppException implements Exception {
  const AppException(this.message);

  factory AppException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const AppException('The request timed out. Please try again.');
      case DioExceptionType.connectionError:
        return const AppException(
          'No internet connection. Check your network and try again.',
        );
      case DioExceptionType.badResponse:
        return AppException(_messageForStatus(error.response?.statusCode));
      case DioExceptionType.cancel:
        return const AppException('The request was cancelled.');
      case DioExceptionType.badCertificate:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.unknown:
        return const AppException('Something went wrong. Please try again.');
    }
  }

  final String message;

  static String _messageForStatus(int? status) {
    if (status == null) return 'Something went wrong. Please try again.';
    if (status == 404) return 'We could not find what you were looking for.';
    if (status == 429) {
      return 'Too many requests. Please wait a moment and try again.';
    }
    if (status >= 500) {
      return 'The server is having problems. Please try again later.';
    }
    return 'Something went wrong (error $status).';
  }

  @override
  String toString() => message;
}