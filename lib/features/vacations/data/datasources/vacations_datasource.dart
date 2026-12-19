import 'package:flowbase/exports.dart';

abstract class VacationsRemoteDataSource {
  Future<VacationsModelResponse> getVacations();

  Future<VacationBalanceModel> getBalance(int year);

  Future<MessageModelResponse> acknowledgePolicy();

  Future<MessageModelResponse> sendRequest(VacationRequestBody body);

  Future<MessageModelResponse> deleteRequest(int id);

  Future<AllRequestsModelResponse> getAllRequests();

  Future<MessageModelResponse> updateRequestStatus(
    int id,
    VacationStatusRequestBody body,
  );
}

class VacationsRemoteDataSourceImpl implements VacationsRemoteDataSource {
  const VacationsRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<VacationsModelResponse> getVacations() => _apiServices.getVacations();

  @override
  Future<VacationBalanceModel> getBalance(int year) =>
      _apiServices.getVacationBalance(year);

  @override
  Future<MessageModelResponse> acknowledgePolicy() =>
      _apiServices.acknowledgeVacationPolicy();

  @override
  Future<MessageModelResponse> sendRequest(VacationRequestBody body) =>
      _apiServices.sendVacationRequest(body);

  @override
  Future<MessageModelResponse> deleteRequest(int id) =>
      _apiServices.deleteVacation(id);

  @override
  Future<AllRequestsModelResponse> getAllRequests() =>
      _apiServices.getAllRequests();

  @override
  Future<MessageModelResponse> updateRequestStatus(
    int id,
    VacationStatusRequestBody body,
  ) => _apiServices.updateVacationStatus(id, body);
}
