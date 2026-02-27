import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:order/core/errors/exceptions.dart';

abstract class Failure extends Equatable {
  const Failure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}

class ApiFailure extends Failure {
  const ApiFailure({required super.message, required this.statusCode});

  final int statusCode;

  ApiFailure.fromException(APIException exception)
    : this(message: exception.message, statusCode: exception.statusCode);

  factory ApiFailure.fromDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
        return const ApiFailure(message: 'Connection error', statusCode: 500);
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiFailure(message: 'Connection timeout', statusCode: 408);
      case DioExceptionType.badResponse:
        return _handleStatusCode(e.response!.statusCode);
      case DioExceptionType.cancel:
        return const ApiFailure(message: 'Request cancelled', statusCode: 499);
      case DioExceptionType.unknown:
        return ApiFailure(message: "Unknown error", statusCode: 500);
      default:
        return ApiFailure(
          message: 'Network error: ${e.message}',
          statusCode: 500,
        );
    }
  }
}

class NoInternetFailure extends Failure {
  const NoInternetFailure() : super(message: "No internet connection");
}

ApiFailure _handleStatusCode(int? statusCode) {
  switch (statusCode) {
    case 400:
      return ApiFailure(message: 'Bad request', statusCode: 400);
    case 401:
      return ApiFailure(message: 'Unauthorized', statusCode: 401);
    case 403:
      return ApiFailure(message: 'Forbidden', statusCode: 403);
    case 404:
      return ApiFailure(message: 'Not found', statusCode: 404);
    case 500:
      return ApiFailure(message: 'Internal server error', statusCode: 500);
    case 502:
      return ApiFailure(message: 'Bad gateway', statusCode: 502);
    default:
      return ApiFailure(message: 'Error', statusCode: statusCode ?? 500);
  }
}
