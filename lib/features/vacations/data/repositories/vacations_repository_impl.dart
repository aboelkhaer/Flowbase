import 'package:flowbase/exports.dart';

class VacationsRepositoryImpl implements VacationsRepository {
  const VacationsRepositoryImpl(this._remoteDataSource, this._networkInfo);

  final VacationsRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, VacationsModelResponse>> getVacations() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.getVacations);

  @override
  Future<Either<Failure, VacationBalanceModel>> getBalance(int year) =>
      guardRemoteCall(_networkInfo, () => _remoteDataSource.getBalance(year));

  @override
  Future<Either<Failure, String?>> acknowledgePolicy() => guardRemoteCall(
    _networkInfo,
    () async => (await _remoteDataSource.acknowledgePolicy()).message,
  );

  @override
  Future<Either<Failure, String?>> sendRequest(VacationRequestBody body) =>
      guardRemoteCall(
        _networkInfo,
        () async => (await _remoteDataSource.sendRequest(body)).message,
      );

  @override
  Future<Either<Failure, String?>> deleteRequest(int id) => guardRemoteCall(
    _networkInfo,
    () async => (await _remoteDataSource.deleteRequest(id)).message,
  );

  @override
  Future<Either<Failure, AllRequestsModelResponse>> getAllRequests() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.getAllRequests);

  @override
  Future<Either<Failure, String?>> updateRequestStatus({
    required int id,
    required RequestStatus status,
  }) => guardRemoteCall(
    _networkInfo,
    () async => (await _remoteDataSource.updateRequestStatus(
      id,
      VacationStatusRequestBody(status: status.apiValue),
    )).message,
  );
}
