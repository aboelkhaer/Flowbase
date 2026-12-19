import 'package:flowbase/exports.dart';

class SignInParams {
  const SignInParams({required this.email, required this.password});

  final String email;
  final String password;
}

class SignInUseCase implements BaseUseCase<SignInParams, UserModel> {
  const SignInUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, UserModel>> excute(SignInParams input) =>
      _repository.signIn(email: input.email, password: input.password);
}
