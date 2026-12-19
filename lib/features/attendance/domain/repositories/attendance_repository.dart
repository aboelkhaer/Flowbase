import 'package:flowbase/exports.dart';

abstract class AttendanceRepository {
  Future<Either<Failure, CompanyDataModel>> getCompanyData();

  /// Clocks in or out from the device's current location. A late clock-in
  /// without [askedNote] resolves to a response that asks for the reason.
  Future<Either<Failure, AttendModelResponse>> punch({
    required PunchDirection direction,
    String? askedNote,
  });

  /// Returns the backend confirmation message.
  Future<Either<Failure, String?>> toggleBreak(PunchDirection direction);

  Future<Either<Failure, OvertimeModelResponse>> toggleOvertime(
    PunchDirection direction,
  );

  Future<Either<Failure, AttendanceModelResponse>> getAttendance();

  /// Returns the backend confirmation message.
  Future<Either<Failure, String?>> reportProblem({
    required int recordId,
    required String note,
  });

  Future<void> openLocationSettings(LocationIssue issue);
}

/// `type` sent to `/attend-v2`, `/break` and `/overtime`.
enum PunchDirection {
  start('in'),
  end('out');

  const PunchDirection(this.apiValue);

  final String apiValue;
}
