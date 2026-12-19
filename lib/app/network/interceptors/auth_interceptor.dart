import 'package:flowbase/exports.dart';

/// Attaches the cached bearer token to every request. The backend resolves
/// the tenant from the token, so no tenant header is sent.
class AuthInterceptor extends Interceptor {
  const AuthInterceptor(this._appPreferences);

  static const String headerName = 'Authorization';

  final AppPreferences _appPreferences;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _appPreferences.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers[headerName] = 'Bearer $token';
    }
    handler.next(options);
  }
}
