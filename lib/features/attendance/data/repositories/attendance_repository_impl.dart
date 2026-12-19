import 'package:flowbase/exports.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  const AttendanceRepositoryImpl(
    this._remoteDataSource,
    this._networkInfo,
    this._locationService,
  );

  final AttendanceRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;
  final LocationService _locationService;

  @override
  Future<Either<Failure, CompanyDataModel>> getCompanyData() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.getCompanyData);

  @override
  Future<Either<Failure, AttendModelResponse>> punch({
    required PunchDirection direction,
    String? askedNote,
  }) async {
    final DeviceLocation location;
    try {
      location = await _locationService.getCurrentLocation();
    } on LocationException catch (error) {
      return Left(_locationFailure(error.issue));
    }
    return guardRemoteCall(_networkInfo, () async {
      try {
        return await _remoteDataSource.attend(
          AttendRequestBody(
            latitude: location.latitude,
            longitude: location.longitude,
            type: direction.apiValue,
            askedNote: askedNote,
          ),
        );
      } on DioException catch (error) {
        // A late clock-in may come back as 422 carrying the delay details.
        if (_delayReasonPrompt(error.response?.data) case final prompt?) {
          return prompt;
        }
        rethrow;
      }
    });
  }

  @override
  Future<Either<Failure, String?>> toggleBreak(PunchDirection direction) =>
      guardRemoteCall(
        _networkInfo,
        () async => (await _remoteDataSource.toggleBreak(
          PunchTypeRequestBody(type: direction.apiValue),
        )).message,
      );

  @override
  Future<Either<Failure, OvertimeModelResponse>> toggleOvertime(
    PunchDirection direction,
  ) => guardRemoteCall(
    _networkInfo,
    () => _remoteDataSource.toggleOvertime(
      PunchTypeRequestBody(type: direction.apiValue),
    ),
  );

  @override
  Future<Either<Failure, AttendanceModelResponse>> getAttendance() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.getAttendance);

  @override
  Future<Either<Failure, String?>> reportProblem({
    required int recordId,
    required String note,
  }) => guardRemoteCall(
    _networkInfo,
    () async => (await _remoteDataSource.reportProblem(
      recordId,
      AttendDisagreeRequestBody(disagreeNote: note),
    )).message,
  );

  @override
  Future<void> openLocationSettings(LocationIssue issue) =>
      _locationService.openSettings(issue);

  static AttendModelResponse? _delayReasonPrompt(Object? data) {
    if (data is! Map<String, dynamic>) return null;
    try {
      final response = AttendModelResponse.fromJson(data);
      return response.needsDelayReason ? response : null;
    } catch (_) {
      return null;
    }
  }

  static Failure _locationFailure(LocationIssue issue) => switch (issue) {
    LocationIssue.serviceDisabled =>
      DataSource.locationServiceDisabled.getFailure(),
    LocationIssue.permissionDenied || LocationIssue.permissionDeniedForever =>
      DataSource.locationPermissionDenied.getFailure(),
    LocationIssue.unavailable => DataSource.locationUnavailable.getFailure(),
  };
}
