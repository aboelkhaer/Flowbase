import 'package:flowbase/exports.dart';

/// Every failure source the app can surface, with its code and message.
///
/// HTTP failures use their status code; local failures use negative codes.
enum DataSource {
  badRequest(400, AppStrings.badRequestError),
  unauthorized(401, AppStrings.unauthorizedError),
  forbidden(403, AppStrings.forbiddenError),
  notFound(404, AppStrings.notFoundError),
  conflict(409, AppStrings.conflictError),
  unprocessableEntity(422, AppStrings.validationError),
  tooManyRequests(429, AppStrings.tooManyRequestsError),
  internalServerError(500, AppStrings.serverError),
  connectTimeout(-1, AppStrings.connectTimeoutError),
  sendTimeout(-2, AppStrings.sendTimeoutError),
  receiveTimeout(-3, AppStrings.receiveTimeoutError),
  badCertificate(-4, AppStrings.badCertificateError),
  cancel(-5, AppStrings.requestCancelledError),
  cacheError(-6, AppStrings.cacheError),
  noInternetConnection(-7, AppStrings.noInternetError),
  invalidResponse(-8, AppStrings.invalidResponseError),
  unknown(-9, AppStrings.unknownError),

  /// 403 for a route outside the tenant's subscription. Screens hide instead
  /// of offering a retry.
  featureNotEnabled(-10, AppStrings.featureNotEnabledError),
  locationServiceDisabled(-11, AppStrings.locationServiceDisabledError),
  locationPermissionDenied(-12, AppStrings.locationPermissionDeniedError),
  locationUnavailable(-13, AppStrings.locationUnavailableError);

  const DataSource(this.code, this.message);

  final int code;
  final String message;

  Failure getFailure() => Failure(code, message);

  /// Maps an HTTP status code to its source; unmapped 5xx codes count as
  /// [internalServerError].
  static DataSource fromStatusCode(int? statusCode) {
    for (final source in values) {
      if (source.code == statusCode) return source;
    }
    if (statusCode != null && statusCode >= 500) return internalServerError;
    return unknown;
  }
}

extension FailureKind on Failure {
  /// Retrying can't help: the tenant isn't subscribed to this module.
  bool get isFeatureNotEnabled => code == DataSource.featureNotEnabled.code;
}
