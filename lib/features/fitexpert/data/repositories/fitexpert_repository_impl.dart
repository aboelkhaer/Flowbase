import 'package:flowbase/exports.dart';

class FitExpertRepositoryImpl implements FitExpertRepository {
  const FitExpertRepositoryImpl(this._remoteDataSource, this._networkInfo);

  final FitExpertRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, SyncProgramsModelResponse>> syncPrograms() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.syncPrograms);
}
