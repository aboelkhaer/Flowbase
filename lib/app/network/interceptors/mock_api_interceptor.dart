import 'package:flowbase/app/network/mock/mock_backend.dart';
import 'package:flowbase/exports.dart';

/// Answers every request from [MockBackend], so the whole stack (Retrofit,
/// interceptors, parsing, repositories, cubits) runs without the server.
///
/// Only added when [ApiEndPoint.useMockApi] is true, and always last: replies
/// still pass through the earlier interceptors, so session handling and
/// logging behave as they do against the real backend.
class MockApiInterceptor extends Interceptor {
  MockApiInterceptor({
    MockBackend? backend,
    this.latency = const Duration(milliseconds: 450),
  }) : _backend = backend ?? MockBackend();

  final MockBackend _backend;
  final Duration latency;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final reply = _backend.handle(options);
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    final response = Response<dynamic>(
      requestOptions: options,
      statusCode: reply.statusCode,
      data: reply.body,
    );
    if (reply.statusCode < 400) {
      handler.resolve(response, true);
    } else {
      handler.reject(
        DioException.badResponse(
          statusCode: reply.statusCode,
          requestOptions: options,
          response: response,
        ),
        true,
      );
    }
  }
}
