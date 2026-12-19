import 'package:flowbase/exports.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final requestOptions = RequestOptions(path: '/api/test');

  DioException badResponse(int statusCode, Object? data) => DioException(
    requestOptions: requestOptions,
    type: DioExceptionType.badResponse,
    response: Response<dynamic>(
      requestOptions: requestOptions,
      statusCode: statusCode,
      data: data,
    ),
  );

  test('prefers the first validation message sent by the API', () {
    final error = badResponse(422, {
      'message': 'The given data was invalid.',
      'errors': {
        'email': ['The email has already been taken.'],
      },
    });

    expect(
      ErrorHandler.handle(error).failure,
      const Failure(422, 'The email has already been taken.'),
    );
  });

  test('falls back to the status message when the body has none', () {
    final error = badResponse(503, '<html>Service Unavailable</html>');

    expect(
      ErrorHandler.handle(error).failure,
      const Failure(503, AppStrings.serverError),
    );
  });

  test('maps the tenant 403 to a feature-not-enabled failure', () {
    final failure = ErrorHandler.handle(
      badResponse(403, {'message': ApiMessages.featureNotEnabled}),
    ).failure;

    expect(failure, DataSource.featureNotEnabled.getFailure());
    expect(failure.isFeatureNotEnabled, isTrue);
  });

  test('keeps the backend message for other 401 and 403 responses', () {
    expect(
      ErrorHandler.handle(
        badResponse(403, {'message': 'Your account is deactivated'}),
      ).failure,
      const Failure(403, 'Your account is deactivated'),
    );
    expect(
      ErrorHandler.handle(badResponse(401, {'message': 'Wrong Password'}))
          .failure,
      const Failure(401, 'Wrong Password'),
    );
  });

  test('maps connection errors to no internet', () {
    final error = DioException.connectionError(
      requestOptions: requestOptions,
      reason: 'Connection refused',
    );

    expect(
      ErrorHandler.handle(error).failure,
      DataSource.noInternetConnection.getFailure(),
    );
  });

  test('maps parsing errors to invalid response', () {
    expect(
      ErrorHandler.handle(const FormatException('Unexpected token')).failure,
      DataSource.invalidResponse.getFailure(),
    );
  });
}
