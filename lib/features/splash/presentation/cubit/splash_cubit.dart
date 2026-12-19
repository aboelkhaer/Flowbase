import 'package:flowbase/exports.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit(
    this._getCachedUserUseCase,
    this._refreshUserUseCase,
    this._hasSeenOnboardingUseCase,
  ) : super(const SplashState.initial());

  final GetCachedUserUseCase _getCachedUserUseCase;
  final RefreshUserUseCase _refreshUserUseCase;
  final HasSeenOnboardingUseCase _hasSeenOnboardingUseCase;

  /// Long enough for the entrance animation to finish before leaving.
  static const Duration _minimumDisplayDuration = Duration(milliseconds: 2600);

  /// Resolves the session while keeping the splash visible for at least
  /// [_minimumDisplayDuration].
  Future<void> checkAuthStatus() async {
    final (next, _) = await (
      _resolveSession(),
      Future<void>.delayed(_minimumDisplayDuration),
    ).wait;
    if (!isClosed) emit(next);
  }

  /// A saved session is re-checked against `/permission` so the menu matches
  /// the server. A rejected token or a deactivated account signs out; being
  /// offline or a server error keeps the cached employee. First-time users
  /// without a session see onboarding once.
  Future<SplashState> _resolveSession() async {
    final cached = (await _getCachedUserUseCase.excute(
      const NoParams(),
    )).fold((_) => null, (user) => user);
    if (cached == null) {
      final seen = (await _hasSeenOnboardingUseCase.excute(
        const NoParams(),
      )).getOrElse(() => false);
      return seen
          ? const SplashState.unauthenticated()
          : const SplashState.needsOnboarding();
    }

    final refreshed = await _refreshUserUseCase.excute(const NoParams());
    return refreshed.fold(
      (failure) => switch (failure.code) {
        401 => const SplashState.unauthenticated(
          message: AppStrings.sessionExpired,
        ),
        403 when ApiMessages.isAccountDeactivated(failure.message) =>
          SplashState.unauthenticated(message: failure.message),
        _ => SplashState.authenticated(cached),
      },
      SplashState.authenticated,
    );
  }
}
