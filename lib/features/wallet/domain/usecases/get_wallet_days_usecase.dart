import 'package:flowbase/exports.dart';

class GetWalletDaysUseCase
    implements BaseUseCase<NoParams, WalletDaysModelResponse> {
  const GetWalletDaysUseCase(this._repository);

  final WalletRepository _repository;

  @override
  Future<Either<Failure, WalletDaysModelResponse>> excute(NoParams input) =>
      _repository.getDays();
}
