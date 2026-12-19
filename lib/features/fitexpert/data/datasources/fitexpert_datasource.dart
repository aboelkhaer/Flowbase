import 'package:flowbase/exports.dart';

abstract class FitExpertRemoteDataSource {
  Future<SyncProgramsModelResponse> syncPrograms();
}

class FitExpertRemoteDataSourceImpl implements FitExpertRemoteDataSource {
  const FitExpertRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<SyncProgramsModelResponse> syncPrograms() =>
      _apiServices.syncProgramsPerCompany();
}
