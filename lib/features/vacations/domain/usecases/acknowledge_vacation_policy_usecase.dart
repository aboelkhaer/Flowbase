import 'package:flowbase/exports.dart';

class AcknowledgeVacationPolicyUseCase
    implements BaseUseCase<NoParams, String?> {
  const AcknowledgeVacationPolicyUseCase(this._repository);

  final VacationsRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(NoParams input) =>
      _repository.acknowledgePolicy();
}
