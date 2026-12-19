import 'package:flowbase/exports.dart';

class ChangePasswordCubit extends Cubit<ActionState> {
  ChangePasswordCubit(this._changePasswordUseCase)
    : super(const ActionState.idle());

  final ChangePasswordUseCase _changePasswordUseCase;

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    emit(const ActionState.inProgress());
    final result = await _changePasswordUseCase.excute(
      ChangePasswordRequestBody(
        currentPassword: currentPassword,
        newPassword: newPassword,
        newPasswordConfirmation: newPassword,
      ),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(ActionState.failed(failure.message)),
      (message) =>
          emit(ActionState.succeeded(message ?? AppStrings.passwordChanged)),
    );
  }
}
