import 'package:flowbase/app/network/interceptors/auth_interceptor.dart';
import 'package:flowbase/exports.dart';

/// Turns session-related error responses into [SessionEvent]s.
///
/// A 401 from `/login` or `/change-password` means wrong credentials, and one
/// from `/logout` means the session is already gone, so those never report an
/// expired session.
class SessionInterceptor extends Interceptor {
  const SessionInterceptor(this._sessionEvents);

  final SessionEvents _sessionEvents;

  static const Set<String> _credentialChecks = {
    ApiEndPoint.login,
    ApiEndPoint.changePassword,
    ApiEndPoint.logout,
  };

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final event = _eventFor(err);
    if (event != null) _sessionEvents.add(event);
    handler.next(err);
  }

  SessionEvent? _eventFor(DioException err) {
    final response = err.response;
    if (response == null) return null;
    final options = err.requestOptions;
    final sentToken = options.headers[AuthInterceptor.headerName] != null;
    final message = ApiErrorModel.tryParseMessage(response.data);
    return switch (response.statusCode) {
      401 when sentToken && !_credentialChecks.contains(options.path) =>
        const SessionExpired(),
      403 when ApiMessages.isAccountDeactivated(message) => AccountDeactivated(
        message ?? ApiMessages.accountDeactivated,
      ),
      403 when ApiMessages.isFeatureNotEnabled(message) =>
        TenantFeatureDisabled(options.path),
      _ => null,
    };
  }
}
