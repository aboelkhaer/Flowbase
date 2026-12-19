import 'package:flowbase/exports.dart';

part 'attendance_history_state.freezed.dart';

@freezed
sealed class AttendanceHistoryState with _$AttendanceHistoryState {
  const factory AttendanceHistoryState.loading() = AttendanceHistoryLoading;

  const factory AttendanceHistoryState.loaded(AttendanceModelResponse data) =
      AttendanceHistoryLoaded;

  const factory AttendanceHistoryState.error(Failure failure) =
      AttendanceHistoryError;
}
