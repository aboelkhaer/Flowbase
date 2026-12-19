import 'package:flowbase/exports.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._signInUseCase) : super(const AuthState.initial());

  final SignInUseCase _signInUseCase;

  Future<void> signIn({required String email, required String password}) async {
    emit(const AuthState.loading());
    final result = await _signInUseCase.excute(
      SignInParams(email: email.trim(), password: password),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(AuthState.error(failure.message)),
      (user) => emit(AuthState.signedIn(user)),
    );
  }
}
