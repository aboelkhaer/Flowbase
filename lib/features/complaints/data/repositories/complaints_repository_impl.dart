import 'package:flowbase/exports.dart';

class ComplaintsRepositoryImpl implements ComplaintsRepository {
  const ComplaintsRepositoryImpl(this._remoteDataSource, this._networkInfo);

  final ComplaintsRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, String?>> sendComplaint({
    required ComplaintType type,
    required String note,
  }) => guardRemoteCall(
    _networkInfo,
    () async => (await _remoteDataSource.sendComplaint(
      ComplaintRequestBody(type: type.apiValue, userNote: note),
    )).message,
  );

  @override
  Future<Either<Failure, List<ComplaintModel>>> getMyComplaints() =>
      guardRemoteCall(
        _networkInfo,
        () async => (await _remoteDataSource.getMyComplaints()).data,
      );

  @override
  Future<Either<Failure, AllComplaintsModelResponse>> getAllComplaints() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.getAllComplaints);

  @override
  Future<Either<Failure, String?>> respond({
    required int id,
    required RequestStatus status,
    required String note,
    required DateTime time,
  }) => guardRemoteCall(
    _networkInfo,
    () async => (await _remoteDataSource.respond(
      id,
      ComplaintUpdateRequestBody(
        status: status.apiValue,
        adminNote: note,
        adminTime: AppFormatters.apiDateTime(time),
      ),
    )).message,
  );
}
