import 'package:flowbase/exports.dart';

class GetCachedUserUseCase implements BaseUseCase<NoParams, UserModel?> {
  const GetCachedUserUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, UserModel?>> excute(NoParams input) =>
      _repository.getCachedUser();
}
