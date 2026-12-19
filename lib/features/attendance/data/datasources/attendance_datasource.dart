import 'package:flowbase/exports.dart';

abstract class AttendanceRemoteDataSource {
  Future<CompanyDataModel> getCompanyData();

  Future<AttendModelResponse> attend(AttendRequestBody body);

  Future<MessageModelResponse> toggleBreak(PunchTypeRequestBody body);

  Future<OvertimeModelResponse> toggleOvertime(PunchTypeRequestBody body);

  Future<AttendanceModelResponse> getAttendance();

  Future<MessageModelResponse> reportProblem(
    int recordId,
    AttendDisagreeRequestBody body,
  );
}

class AttendanceRemoteDataSourceImpl implements AttendanceRemoteDataSource {
  const AttendanceRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<CompanyDataModel> getCompanyData() => _apiServices.getCompanyData();

  @override
  Future<AttendModelResponse> attend(AttendRequestBody body) =>
      _apiServices.attend(body);

  @override
  Future<MessageModelResponse> toggleBreak(PunchTypeRequestBody body) =>
      _apiServices.toggleBreak(body);

  @override
  Future<OvertimeModelResponse> toggleOvertime(PunchTypeRequestBody body) =>
      _apiServices.toggleOvertime(body);

  @override
  Future<AttendanceModelResponse> getAttendance() =>
      _apiServices.getAttendance();

  @override
  Future<MessageModelResponse> reportProblem(
    int recordId,
    AttendDisagreeRequestBody body,
  ) => _apiServices.reportAttendanceProblem(recordId, body);
}
