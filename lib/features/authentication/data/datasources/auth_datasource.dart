import 'package:flowbase/exports.dart';

abstract class AuthRemoteDataSource {
  Future<SignInModelResponse> signIn(SignInRequestBody body);

  Future<MessageModelResponse> signOut();

  Future<PermissionModelResponse> getPermission();

  Future<MessageModelResponse> changePassword(ChangePasswordRequestBody body);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<SignInModelResponse> signIn(SignInRequestBody body) =>
      _apiServices.signIn(body);

  @override
  Future<MessageModelResponse> signOut() => _apiServices.signOut();

  @override
  Future<PermissionModelResponse> getPermission() =>
      _apiServices.getPermission();

  @override
  Future<MessageModelResponse> changePassword(ChangePasswordRequestBody body) =>
      _apiServices.changePassword(body);
}
