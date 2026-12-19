import 'package:flowbase/exports.dart';

abstract class WalletRemoteDataSource {
  Future<UserWalletModelResponse> getSummary();

  Future<WalletDaysModelResponse> getDays();
}

class WalletRemoteDataSourceImpl implements WalletRemoteDataSource {
  const WalletRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<UserWalletModelResponse> getSummary() => _apiServices.getUserWallet();

  @override
  Future<WalletDaysModelResponse> getDays() => _apiServices.getWalletDays();
}
