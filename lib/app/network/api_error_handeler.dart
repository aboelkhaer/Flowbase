import 'package:flowbase/exports.dart';

/// Converts any error thrown below the repository layer into a [Failure].
///
/// Usage in repositories: `Left(ErrorHandler.handle(error).failure)`.
class ErrorHandler {
  ErrorHandler.handle(Object error) : failure = _mapError(error);

  final Failure failure;

  static Failure _mapError(Object error) {
    return switch (error) {
      DioException() => _mapDioException(error),
      TypeError() ||
      FormatException() ||
      CheckedFromJsonException() => DataSource.invalidResponse.getFailure(),
      _ => DataSource.unknown.getFailure(),
    };
  }

  static Failure _mapDioException(DioException error) {
    return switch (error.type) {
      DioExceptionType.connectionTimeout =>
        DataSource.connectTimeout.getFailure(),
      DioExceptionType.sendTimeout => DataSource.sendTimeout.getFailure(),
      DioExceptionType.receiveTimeout || DioExceptionType.transformTimeout =>
        DataSource.receiveTimeout.getFailure(),
      DioExceptionType.badCertificate => DataSource.badCertificate.getFailure(),
      DioExceptionType.badResponse => _mapBadResponse(error.response),
      DioExceptionType.cancel => DataSource.cancel.getFailure(),
      DioExceptionType.connectionError =>
        DataSource.noInternetConnection.getFailure(),
      DioExceptionType.unknown => DataSource.unknown.getFailure(),
    };
  }

  /// Prefers the message sent by the API over the generic one for the status.
  static Failure _mapBadResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;
    final apiMessage = ApiErrorModel.tryParseMessage(response?.data);
    if (statusCode == 403 && ApiMessages.isFeatureNotEnabled(apiMessage)) {
      return DataSource.featureNotEnabled.getFailure();
    }
    final source = DataSource.fromStatusCode(statusCode);
    return Failure(statusCode ?? source.code, apiMessage ?? source.message);
  }
}
