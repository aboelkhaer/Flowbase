import 'package:flowbase/exports.dart';

class ChangePasswordUseCase
    implements BaseUseCase<ChangePasswordRequestBody, String?> {
  const ChangePasswordUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(ChangePasswordRequestBody input) =>
      _repository.changePassword(input);
}
