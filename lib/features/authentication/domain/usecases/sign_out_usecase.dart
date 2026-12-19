import 'package:flowbase/exports.dart';

class SignOutUseCase implements BaseUseCase<NoParams, Unit> {
  const SignOutUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, Unit>> excute(NoParams input) => _repository.signOut();
}
