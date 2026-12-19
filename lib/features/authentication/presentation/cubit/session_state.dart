import 'package:flowbase/exports.dart';

part 'session_state.freezed.dart';

@freezed
abstract class SessionState with _$SessionState {
  const factory SessionState({
    UserModel? user,
    @Default(false) bool isSigningOut,

    /// Why the session ended when the app ended it (expired, deactivated).
    String? endReason,
  }) = _SessionState;

  const SessionState._();

  bool get isSignedIn => user != null;

  UserAccess get access => user?.access ?? UserAccess.none;
}
