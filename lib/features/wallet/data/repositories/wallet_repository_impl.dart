import 'package:flowbase/exports.dart';

class WalletRepositoryImpl implements WalletRepository {
  const WalletRepositoryImpl(this._remoteDataSource, this._networkInfo);

  final WalletRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, UserWalletModelResponse>> getSummary() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.getSummary);

  @override
  Future<Either<Failure, WalletDaysModelResponse>> getDays() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.getDays);
}
