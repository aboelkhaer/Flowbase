import 'package:flowbase/exports.dart';

class VacationRequestCubit extends Cubit<ActionState> {
  VacationRequestCubit(this._sendVacationRequestUseCase)
    : super(const ActionState.idle());

  final SendVacationRequestUseCase _sendVacationRequestUseCase;

  Future<void> submit(VacationRequestParams params) async {
    emit(const ActionState.inProgress());
    final result = await _sendVacationRequestUseCase.excute(params);
    if (isClosed) return;
    result.fold(
      (failure) => emit(ActionState.failed(failure.message)),
      (message) =>
          emit(ActionState.succeeded(message ?? AppStrings.requestSubmitted)),
    );
  }
}
