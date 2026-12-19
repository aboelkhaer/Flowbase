import 'package:flowbase/exports.dart';

class GetAttendanceUseCase
    implements BaseUseCase<NoParams, AttendanceModelResponse> {
  const GetAttendanceUseCase(this._repository);

  final AttendanceRepository _repository;

  @override
  Future<Either<Failure, AttendanceModelResponse>> excute(NoParams input) =>
      _repository.getAttendance();
}
