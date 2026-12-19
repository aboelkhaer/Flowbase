import 'package:flowbase/exports.dart';

abstract class ComplaintsRemoteDataSource {
  Future<MessageModelResponse> sendComplaint(ComplaintRequestBody body);

  Future<ComplaintsModelResponse> getMyComplaints();

  Future<AllComplaintsModelResponse> getAllComplaints();

  Future<MessageModelResponse> respond(
    int id,
    ComplaintUpdateRequestBody body,
  );
}

class ComplaintsRemoteDataSourceImpl implements ComplaintsRemoteDataSource {
  const ComplaintsRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<MessageModelResponse> sendComplaint(ComplaintRequestBody body) =>
      _apiServices.sendComplaint(body);

  @override
  Future<ComplaintsModelResponse> getMyComplaints() =>
      _apiServices.getComplaints();

  @override
  Future<AllComplaintsModelResponse> getAllComplaints() =>
      _apiServices.getAllComplaints();

  @override
  Future<MessageModelResponse> respond(
    int id,
    ComplaintUpdateRequestBody body,
  ) => _apiServices.updateComplaint(id, body);
}
