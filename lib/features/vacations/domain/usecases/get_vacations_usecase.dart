import 'package:flowbase/exports.dart';

class GetVacationsUseCase
    implements BaseUseCase<NoParams, VacationsModelResponse> {
  const GetVacationsUseCase(this._repository);

  final VacationsRepository _repository;

  @override
  Future<Either<Failure, VacationsModelResponse>> excute(NoParams input) =>
      _repository.getVacations();
}
