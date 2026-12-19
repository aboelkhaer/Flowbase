import 'package:flowbase/exports.dart';

part 'splash_state.freezed.dart';

@freezed
sealed class SplashState with _$SplashState {
  const factory SplashState.initial() = SplashInitial;

  const factory SplashState.authenticated(UserModel user) = SplashAuthenticated;

  /// First launch: show the product tour before sign-in.
  const factory SplashState.needsOnboarding() = SplashNeedsOnboarding;

  /// [message] explains why a saved session was rejected.
  const factory SplashState.unauthenticated({String? message}) =
      SplashUnauthenticated;
}
