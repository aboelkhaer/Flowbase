import 'package:flowbase/exports.dart';

class GetWalletSummaryUseCase
    implements BaseUseCase<NoParams, UserWalletModelResponse> {
  const GetWalletSummaryUseCase(this._repository);

  final WalletRepository _repository;

  @override
  Future<Either<Failure, UserWalletModelResponse>> excute(NoParams input) =>
      _repository.getSummary();
}
