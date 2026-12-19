import 'package:flowbase/exports.dart';

part 'auth_state.freezed.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;

  const factory AuthState.loading() = AuthLoading;

  const factory AuthState.signedIn(UserModel user) = AuthSignedIn;

  const factory AuthState.error(String message) = AuthError;
}
