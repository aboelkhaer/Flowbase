import 'package:flowbase/exports.dart';

part 'action_state.freezed.dart';

/// State of a one-off action such as submitting a form or changing a status.
@freezed
sealed class ActionState with _$ActionState {
  const factory ActionState.idle() = ActionIdle;

  const factory ActionState.inProgress() = ActionInProgress;

  /// [message] is the backend confirmation, or a local fallback.
  const factory ActionState.succeeded(String message) = ActionSucceeded;

  const factory ActionState.failed(String message) = ActionFailed;
}
