import 'package:flowbase/exports.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkInfo,
    this._pushTokenProvider,
  );

  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;
  final PushTokenProvider _pushTokenProvider;

  @override
  Future<Either<Failure, UserModel>> signIn({
    required String email,
    required String password,
  }) async {
    if (!await _networkInfo.isConnected) {
      return Left(DataSource.noInternetConnection.getFailure());
    }
    try {
      final response = await _remoteDataSource.signIn(
        SignInRequestBody(
          email: email,
          password: password,
          fcmToken: await _pushTokenProvider.getToken(),
        ),
      );
      final token = response.token;
      final user = response.user;
      if (token == null || token.isEmpty || user == null) {
        return Left(DataSource.invalidResponse.getFailure());
      }
      await _localDataSource.cacheSession(token: token, user: user);
      return Right(user);
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, UserModel?>> getCachedUser() async {
    try {
      final token = _localDataSource.getToken();
      if (token == null || token.isEmpty) return const Right(null);
      return Right(_localDataSource.getCachedUser());
    } catch (_) {
      return Left(DataSource.cacheError.getFailure());
    }
  }

  @override
  Future<Either<Failure, UserModel>> refreshUser() async {
    if (!await _networkInfo.isConnected) {
      return Left(DataSource.noInternetConnection.getFailure());
    }
    try {
      final user = (await _remoteDataSource.getPermission()).data;
      if (user == null) return Left(DataSource.invalidResponse.getFailure());
      await _localDataSource.cacheUser(user);
      return Right(user);
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, Unit>> cacheUser(UserModel user) async {
    try {
      await _localDataSource.cacheUser(user);
      return const Right(unit);
    } catch (_) {
      return Left(DataSource.cacheError.getFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.signOut();
      } catch (_) {
        // The local session is cleared regardless; an unreachable or expired
        // token must not keep the user signed in.
      }
    }
    return clearSession();
  }

  @override
  Future<Either<Failure, Unit>> clearSession() async {
    try {
      await _localDataSource.clearSession();
      return const Right(unit);
    } catch (_) {
      return Left(DataSource.cacheError.getFailure());
    }
  }

  @override
  Future<Either<Failure, String?>> changePassword(
    ChangePasswordRequestBody body,
  ) async {
    if (!await _networkInfo.isConnected) {
      return Left(DataSource.noInternetConnection.getFailure());
    }
    try {
      return Right((await _remoteDataSource.changePassword(body)).message);
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }
}
