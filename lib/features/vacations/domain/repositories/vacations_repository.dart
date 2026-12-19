import 'package:flowbase/exports.dart';

/// Write methods return the backend confirmation message.
abstract class VacationsRepository {
  Future<Either<Failure, VacationsModelResponse>> getVacations();

  Future<Either<Failure, VacationBalanceModel>> getBalance(int year);

  Future<Either<Failure, String?>> acknowledgePolicy();

  Future<Either<Failure, String?>> sendRequest(VacationRequestBody body);

  Future<Either<Failure, String?>> deleteRequest(int id);

  Future<Either<Failure, AllRequestsModelResponse>> getAllRequests();

  Future<Either<Failure, String?>> updateRequestStatus({
    required int id,
    required RequestStatus status,
  });
}
