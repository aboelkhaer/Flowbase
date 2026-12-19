import 'package:flowbase/exports.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remoteDataSource, this._networkInfo);

  final HomeRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, HomeDataModel>> getHome() => guardRemoteCall(
    _networkInfo,
    () async => requireField((await _remoteDataSource.getHome()).data, 'data'),
  );
}
