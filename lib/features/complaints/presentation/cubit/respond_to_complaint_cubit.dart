import 'package:flowbase/exports.dart';

class RespondToComplaintCubit extends Cubit<ActionState> {
  RespondToComplaintCubit(this._respondToComplaintUseCase)
    : super(const ActionState.idle());

  final RespondToComplaintUseCase _respondToComplaintUseCase;

  Future<void> submit(RespondToComplaintParams params) async {
    emit(const ActionState.inProgress());
    final result = await _respondToComplaintUseCase.excute(params);
    if (isClosed) return;
    result.fold(
      (failure) => emit(ActionState.failed(failure.message)),
      (message) =>
          emit(ActionState.succeeded(message ?? AppStrings.responseSent)),
    );
  }
}
