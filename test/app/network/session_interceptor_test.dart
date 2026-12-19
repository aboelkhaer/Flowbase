import 'package:flowbase/app/network/interceptors/session_interceptor.dart';
import 'package:flowbase/exports.dart';
import 'package:flutter_test/flutter_test.dart';

class _RecordingHandler extends ErrorInterceptorHandler {
  DioException? passedOn;

  @override
  void next(DioException error) => passedOn = error;
}

void main() {
  late SessionEvents events;
  late List<SessionEvent> received;
  late SessionInterceptor interceptor;

  setUp(() {
    events = SessionEvents();
    received = [];
    events.stream.listen(received.add);
    interceptor = SessionInterceptor(events);
  });

  Future<List<SessionEvent>> fail(
    String path,
    int statusCode, {
    Object? data,
    bool withToken = true,
  }) async {
    final options = RequestOptions(
      path: path,
      headers: {if (withToken) 'Authorization': 'Bearer token'},
    );
    final handler = _RecordingHandler();
    interceptor.onError(
      DioException.badResponse(
        statusCode: statusCode,
        requestOptions: options,
        response: Response<dynamic>(
          requestOptions: options,
          statusCode: statusCode,
          data: data,
        ),
      ),
      handler,
    );
    expect(handler.passedOn, isNotNull, reason: 'errors always continue');
    await Future<void>.delayed(Duration.zero);
    return received;
  }

  test('a 401 on an authenticated call expires the session', () async {
    expect(await fail(ApiEndPoint.homeProfile, 401), [
      isA<SessionExpired>(),
    ]);
  });

  test('a 401 from sign-in or change-password is a credentials error', () async {
    await fail(ApiEndPoint.login, 401, withToken: false);
    await fail(ApiEndPoint.changePassword, 401, data: {'message': 'Wrong Password'});

    expect(received, isEmpty);
  });

  test('the deactivated 403 is reported with its message', () async {
    final events = await fail(
      ApiEndPoint.homeProfile,
      403,
      data: {'message': 'Your account is deactivated'},
    );

    expect(events.single, isA<AccountDeactivated>());
    expect(
      (events.single as AccountDeactivated).message,
      'Your account is deactivated',
    );
  });

  test('the tenant 403 reports the stale feature path', () async {
    final events = await fail(
      '/tasks',
      403,
      data: {'message': ApiMessages.featureNotEnabled},
    );

    expect((events.single as TenantFeatureDisabled).path, '/tasks');
  });

  test('other 403s, like being outside the company area, are left alone', () async {
    await fail(
      ApiEndPoint.attend,
      403,
      data: {'message': 'You are not within the company area'},
    );

    expect(received, isEmpty);
  });
}
