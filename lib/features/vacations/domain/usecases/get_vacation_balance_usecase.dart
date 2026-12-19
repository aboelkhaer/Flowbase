import 'package:flowbase/exports.dart';

/// Input is the year.
class GetVacationBalanceUseCase
    implements BaseUseCase<int, VacationBalanceModel> {
  const GetVacationBalanceUseCase(this._repository);

  final VacationsRepository _repository;

  @override
  Future<Either<Failure, VacationBalanceModel>> excute(int input) =>
      _repository.getBalance(input);
}
