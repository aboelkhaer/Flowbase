import 'package:flowbase/exports.dart';

class AttendanceHistoryCubit extends Cubit<AttendanceHistoryState> {
  AttendanceHistoryCubit(this._getAttendanceUseCase)
    : super(const AttendanceHistoryState.loading());

  final GetAttendanceUseCase _getAttendanceUseCase;

  Future<void> load({bool silent = false}) async {
    final hadData = state is AttendanceHistoryLoaded;
    if (!silent || !hadData) emit(const AttendanceHistoryState.loading());
    final result = await _getAttendanceUseCase.excute(const NoParams());
    if (isClosed) return;
    result.fold((failure) {
      if (silent && hadData) return;
      emit(AttendanceHistoryState.error(failure));
    }, (data) => emit(AttendanceHistoryState.loaded(data)));
  }
}
