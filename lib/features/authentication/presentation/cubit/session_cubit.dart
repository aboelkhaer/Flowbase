import 'dart:async';

import 'package:flowbase/exports.dart';

/// Owns the signed-in employee for the whole app: the source of the menu
/// (features, permissions, role kind) and of session-wide reactions to the
/// network (expired token, deactivated account, stale features).
class SessionCubit extends Cubit<SessionState> {
  SessionCubit(
    this._refreshUserUseCase,
    this._cacheUserUseCase,
    this._signOutUseCase,
    this._clearSessionUseCase,
    SessionEvents sessionEvents,
  ) : super(const SessionState()) {
    _eventsSubscription = sessionEvents.stream.listen(_onSessionEvent);
  }

  final RefreshUserUseCase _refreshUserUseCase;
  final CacheUserUseCase _cacheUserUseCase;
  final SignOutUseCase _signOutUseCase;
  final ClearSessionUseCase _clearSessionUseCase;
  late final StreamSubscription<SessionEvent> _eventsSubscription;

  static const Duration _featureRefreshCooldown = Duration(seconds: 10);
  DateTime? _lastFeatureRefresh;

  void start(UserModel user) => emit(SessionState(user: user));

  /// Reloads features, permissions and role from `/permission`. Failures keep
  /// the current user; an invalid token ends the session through
  /// [SessionEvents].
  Future<void> refresh() async {
    if (!state.isSignedIn) return;
    final result = await _refreshUserUseCase.excute(const NoParams());
    if (isClosed || !state.isSignedIn) return;
    result.fold((_) {}, (user) => emit(state.copyWith(user: user)));
  }

  /// Applies the `features` list other endpoints return (`/home-profile`).
  Future<void> syncFeatures(List<String> features) async {
    final user = state.user;
    if (user == null || listEquals(user.features, features)) return;
    final updated = user.copyWith(features: features);
    emit(state.copyWith(user: updated));
    await _cacheUserUseCase.excute(updated);
  }

  Future<void> signOut() async {
    if (!state.isSignedIn || state.isSigningOut) return;
    emit(state.copyWith(isSigningOut: true));
    await _signOutUseCase.excute(const NoParams());
    if (isClosed) return;
    emit(const SessionState());
  }

  Future<void> _end(String reason) async {
    await _clearSessionUseCase.excute(const NoParams());
    if (isClosed) return;
    emit(SessionState(endReason: reason));
  }

  void _onSessionEvent(SessionEvent event) {
    switch (event) {
      case SessionExpired():
        unawaited(_end(AppStrings.sessionExpired));
      case AccountDeactivated(:final message):
        unawaited(_end(message));
      case TenantFeatureDisabled():
        final now = DateTime.now();
        final last = _lastFeatureRefresh;
        if (last != null && now.difference(last) < _featureRefreshCooldown) {
          return;
        }
        _lastFeatureRefresh = now;
        unawaited(refresh());
    }
  }

  @override
  Future<void> close() async {
    await _eventsSubscription.cancel();
    return super.close();
  }
}
