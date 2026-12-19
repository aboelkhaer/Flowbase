import 'package:flowbase/exports.dart';

class RefreshUserUseCase implements BaseUseCase<NoParams, UserModel> {
  const RefreshUserUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, UserModel>> excute(NoParams input) =>
      _repository.refreshUser();
}
