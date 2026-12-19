import 'package:flowbase/exports.dart';

class SendComplaintCubit extends Cubit<ActionState> {
  SendComplaintCubit(this._sendComplaintUseCase)
    : super(const ActionState.idle());

  final SendComplaintUseCase _sendComplaintUseCase;

  Future<void> submit({
    required ComplaintType type,
    required String note,
  }) async {
    emit(const ActionState.inProgress());
    final result = await _sendComplaintUseCase.excute(
      SendComplaintParams(type: type, note: note),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(ActionState.failed(failure.message)),
      (message) =>
          emit(ActionState.succeeded(message ?? AppStrings.complaintSent)),
    );
  }
}
