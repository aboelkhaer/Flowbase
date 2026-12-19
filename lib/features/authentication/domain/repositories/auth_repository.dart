import 'package:flowbase/exports.dart';

abstract class AuthRepository {
  /// Signs in and caches the token and user.
  Future<Either<Failure, UserModel>> signIn({
    required String email,
    required String password,
  });

  /// The saved user, or null when there is no complete saved session.
  Future<Either<Failure, UserModel?>> getCachedUser();

  /// Reloads the user (features, permissions, role) from `/permission`.
  Future<Either<Failure, UserModel>> refreshUser();

  Future<Either<Failure, Unit>> cacheUser(UserModel user);

  /// Revokes the token on the backend when possible, then clears the local
  /// session either way.
  Future<Either<Failure, Unit>> signOut();

  /// Clears the local session without calling the backend.
  Future<Either<Failure, Unit>> clearSession();

  /// Returns the backend confirmation message.
  Future<Either<Failure, String?>> changePassword(
    ChangePasswordRequestBody body,
  );
}
