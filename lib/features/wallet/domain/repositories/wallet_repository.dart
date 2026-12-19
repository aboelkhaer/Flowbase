import 'package:flowbase/exports.dart';

abstract class WalletRepository {
  Future<Either<Failure, UserWalletModelResponse>> getSummary();

  Future<Either<Failure, WalletDaysModelResponse>> getDays();
}
