import 'package:flowbase/exports.dart';

class ReportAttendanceProblemCubit extends Cubit<ActionState> {
  ReportAttendanceProblemCubit(this._reportAttendanceProblemUseCase)
    : super(const ActionState.idle());

  final ReportAttendanceProblemUseCase _reportAttendanceProblemUseCase;

  Future<void> submit({required int recordId, required String note}) async {
    emit(const ActionState.inProgress());
    final result = await _reportAttendanceProblemUseCase.excute(
      ReportAttendanceProblemParams(recordId: recordId, note: note.trim()),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(ActionState.failed(failure.message)),
      (message) =>
          emit(ActionState.succeeded(message ?? AppStrings.problemReported)),
    );
  }
}
