import 'package:flowbase/exports.dart';

class ClearSessionUseCase implements BaseUseCase<NoParams, Unit> {
  const ClearSessionUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, Unit>> excute(NoParams input) =>
      _repository.clearSession();
}
