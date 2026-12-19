import 'package:flowbase/exports.dart';

class PunchCubit extends Cubit<PunchState> {
  PunchCubit(
    this._getCompanyDataUseCase,
    this._punchUseCase,
    this._toggleBreakUseCase,
    this._toggleOvertimeUseCase,
    this._openLocationSettingsUseCase,
  ) : super(const PunchState.loading());

  final GetCompanyDataUseCase _getCompanyDataUseCase;
  final PunchUseCase _punchUseCase;
  final ToggleBreakUseCase _toggleBreakUseCase;
  final ToggleOvertimeUseCase _toggleOvertimeUseCase;
  final OpenLocationSettingsUseCase _openLocationSettingsUseCase;

  Future<void> load({bool silent = false}) async {
    if (!silent || state is! PunchReady) emit(const PunchState.loading());
    final result = await _getCompanyDataUseCase.excute(const NoParams());
    if (isClosed) return;
    result.fold((failure) {
      if (silent && state is PunchReady) return;
      emit(PunchState.error(failure));
    }, (day) => emit(PunchState.ready(day)));
  }

  /// [delayReason] answers a [DelayReasonRequired] for a late clock-in.
  Future<void> perform(PunchAction action, {String? delayReason}) async {
    final current = state;
    if (current is! PunchReady || current.busyAction != null) return;
    emit(current.copyWith(busyAction: action, feedback: null));

    final Either<Failure, PunchFeedback> result = switch (action) {
      PunchAction.clockIn => await _punch(PunchDirection.start, delayReason),
      PunchAction.clockOut => await _punch(PunchDirection.end, null),
      PunchAction.startBreak => await _toggleBreak(PunchDirection.start),
      PunchAction.endBreak => await _toggleBreak(PunchDirection.end),
      PunchAction.startOvertime => await _toggleOvertime(PunchDirection.start),
      PunchAction.endOvertime => await _toggleOvertime(PunchDirection.end),
    };
    if (isClosed) return;

    switch (result) {
      case Left(value: final failure):
        emit(current.copyWith(busyAction: null, feedback: PunchFailed(failure)));
      case Right(value: final DelayReasonRequired prompt):
        emit(current.copyWith(busyAction: null, feedback: prompt));
      case Right(value: final feedback):
        final refreshed = await _getCompanyDataUseCase.excute(const NoParams());
        if (isClosed) return;
        emit(
          PunchState.ready(
            refreshed.fold((_) => current.day, (day) => day),
            feedback: feedback,
          ),
        );
    }
  }

  /// Opens the settings screen that fixes the location [failure].
  Future<void> openLocationSettings(Failure failure) async {
    final issue = failure.code == DataSource.locationServiceDisabled.code
        ? LocationIssue.serviceDisabled
        : LocationIssue.permissionDeniedForever;
    await _openLocationSettingsUseCase.excute(issue);
  }

  Future<Either<Failure, PunchFeedback>> _punch(
    PunchDirection direction,
    String? delayReason,
  ) async {
    final result = await _punchUseCase.excute(
      PunchParams(direction: direction, delayReason: delayReason),
    );
    return result.map((response) {
      if (direction == PunchDirection.start && response.needsDelayReason) {
        return DelayReasonRequired(response.delayMinutes);
      }
      return PunchSucceeded(
        response.message ??
            (direction == PunchDirection.start
                ? AppStrings.clockedInAt
                : AppStrings.clockedOutAt),
      );
    });
  }

  Future<Either<Failure, PunchFeedback>> _toggleBreak(
    PunchDirection direction,
  ) async {
    final result = await _toggleBreakUseCase.excute(direction);
    return result.map(
      (message) => PunchSucceeded(message ?? AppStrings.breakTime),
    );
  }

  Future<Either<Failure, PunchFeedback>> _toggleOvertime(
    PunchDirection direction,
  ) async {
    final result = await _toggleOvertimeUseCase.excute(direction);
    return result.map((response) {
      final bonus = response.overtimeBonus;
      final message = response.message ?? AppStrings.overtime;
      return PunchSucceeded(
        bonus == null
            ? message
            : '$message · ${AppStrings.overtimeBonus}: '
                  '${AppFormatters.amount(bonus)}',
      );
    });
  }
}
