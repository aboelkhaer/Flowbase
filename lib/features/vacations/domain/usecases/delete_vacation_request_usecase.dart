import 'package:flowbase/exports.dart';

/// Input is the request id.
class DeleteVacationRequestUseCase implements BaseUseCase<int, String?> {
  const DeleteVacationRequestUseCase(this._repository);

  final VacationsRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(int input) =>
      _repository.deleteRequest(input);
}
