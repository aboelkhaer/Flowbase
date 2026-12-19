import 'package:flowbase/exports.dart';

/// Runs [call] when the device is online and maps anything it throws to a
/// [Failure]. Throw a [FormatException] from [call] for a payload that parsed
/// but is unusable (e.g. a missing `data` block).
Future<Either<Failure, T>> guardRemoteCall<T>(
  NetworkInfo networkInfo,
  Future<T> Function() call,
) async {
  if (!await networkInfo.isConnected) {
    return Left(DataSource.noInternetConnection.getFailure());
  }
  try {
    return Right(await call());
  } catch (error) {
    return Left(ErrorHandler.handle(error).failure);
  }
}

/// Returns [value], or throws a [FormatException] naming [field] when the API
/// left it out.
T requireField<T extends Object>(T? value, String field) =>
    value ?? (throw FormatException('Missing "$field" in the response.'));
