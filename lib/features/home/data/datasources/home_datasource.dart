import 'package:flowbase/exports.dart';

abstract class HomeRemoteDataSource {
  Future<HomeModelResponse> getHome();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<HomeModelResponse> getHome() => _apiServices.getHome();
}
