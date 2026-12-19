import 'package:flowbase/exports.dart';

/// Write methods return the backend confirmation message.
abstract class ComplaintsRepository {
  Future<Either<Failure, String?>> sendComplaint({
    required ComplaintType type,
    required String note,
  });

  Future<Either<Failure, List<ComplaintModel>>> getMyComplaints();

  Future<Either<Failure, AllComplaintsModelResponse>> getAllComplaints();

  Future<Either<Failure, String?>> respond({
    required int id,
    required RequestStatus status,
    required String note,
    required DateTime time,
  });
}
