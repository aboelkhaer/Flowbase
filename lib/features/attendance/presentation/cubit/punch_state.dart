import 'package:flowbase/exports.dart';

part 'punch_state.freezed.dart';

enum PunchAction {
  clockIn(AppStrings.clockIn, Icons.login_rounded),
  clockOut(AppStrings.clockOut, Icons.logout_rounded),
  startBreak(AppStrings.startBreak, Icons.free_breakfast_outlined),
  endBreak(AppStrings.endBreak, Icons.work_outline_rounded),
  startOvertime(AppStrings.startOvertime, Icons.more_time_rounded),
  endOvertime(AppStrings.endOvertime, Icons.timer_off_outlined);

  const PunchAction(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// One-time outcome of a punch, shown by the page and then dropped.
sealed class PunchFeedback {
  const PunchFeedback();
}

final class PunchSucceeded extends PunchFeedback {
  const PunchSucceeded(this.message);

  final String message;
}

final class PunchFailed extends PunchFeedback {
  const PunchFailed(this.failure);

  final Failure failure;
}

/// The clock-in is late; ask for a reason and clock in again with it.
final class DelayReasonRequired extends PunchFeedback {
  const DelayReasonRequired(this.delayMinutes);

  final String? delayMinutes;
}

@freezed
sealed class PunchState with _$PunchState {
  const factory PunchState.loading() = PunchLoading;

  const factory PunchState.error(Failure failure) = PunchError;

  const factory PunchState.ready(
    CompanyDataModel day, {
    PunchAction? busyAction,
    PunchFeedback? feedback,
  }) = PunchReady;
}
