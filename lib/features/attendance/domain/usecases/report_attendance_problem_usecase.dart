import 'package:flowbase/exports.dart';

class ReportAttendanceProblemParams {
  const ReportAttendanceProblemParams({
    required this.recordId,
    required this.note,
  });

  final int recordId;
  final String note;
}

class ReportAttendanceProblemUseCase
    implements BaseUseCase<ReportAttendanceProblemParams, String?> {
  const ReportAttendanceProblemUseCase(this._repository);

  final AttendanceRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(
    ReportAttendanceProblemParams input,
  ) => _repository.reportProblem(recordId: input.recordId, note: input.note);
}
