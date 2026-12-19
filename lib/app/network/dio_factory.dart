import 'package:flowbase/app/network/interceptors/auth_interceptor.dart';
import 'package:flowbase/app/network/interceptors/mock_api_interceptor.dart';
import 'package:flowbase/app/network/interceptors/session_interceptor.dart';
import 'package:flowbase/exports.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Builds the single [Dio] instance used by [ApiServices].
class DioFactory {
  const DioFactory(this._appPreferences, this._sessionEvents);

  final AppPreferences _appPreferences;
  final SessionEvents _sessionEvents;

  Dio getDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndPoint.baseUrl,
        connectTimeout: ApiEndPoint.connectTimeout,
        sendTimeout: ApiEndPoint.sendTimeout,
        receiveTimeout: ApiEndPoint.receiveTimeout,
        contentType: Headers.jsonContentType,
        headers: {Headers.acceptHeader: Headers.jsonContentType},
      ),
    );

    dio.interceptors
      ..add(AuthInterceptor(_appPreferences))
      ..add(SessionInterceptor(_sessionEvents));
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(requestHeader: true, requestBody: true),
      );
    }
    // Must stay last so the interceptors above still see mocked requests.
    if (ApiEndPoint.useMockApi) {
      dio.interceptors.add(MockApiInterceptor());
    }
    return dio;
  }
}
