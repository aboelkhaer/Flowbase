import 'package:flowbase/exports.dart';

abstract class AuthLocalDataSource {
  String? getToken();

  UserModel? getCachedUser();

  Future<void> cacheSession({required String token, required UserModel user});

  Future<void> cacheUser(UserModel user);

  Future<void> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  const AuthLocalDataSourceImpl(this._appPreferences);

  final AppPreferences _appPreferences;

  @override
  String? getToken() => _appPreferences.getToken();

  @override
  UserModel? getCachedUser() {
    final json = _appPreferences.getUser();
    return json == null ? null : UserModel.fromJson(json);
  }

  @override
  Future<void> cacheSession({
    required String token,
    required UserModel user,
  }) async {
    await _appPreferences.setToken(token);
    await cacheUser(user);
  }

  @override
  Future<void> cacheUser(UserModel user) =>
      _appPreferences.setUser(user.toJson());

  @override
  Future<void> clearSession() => _appPreferences.clearSession();
}
