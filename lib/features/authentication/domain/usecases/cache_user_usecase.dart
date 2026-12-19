import 'package:flowbase/exports.dart';

class CacheUserUseCase implements BaseUseCase<UserModel, Unit> {
  const CacheUserUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, Unit>> excute(UserModel input) =>
      _repository.cacheUser(input);
}
