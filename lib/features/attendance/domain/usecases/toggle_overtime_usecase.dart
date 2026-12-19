import 'package:flowbase/exports.dart';

class ToggleOvertimeUseCase
    implements BaseUseCase<PunchDirection, OvertimeModelResponse> {
  const ToggleOvertimeUseCase(this._repository);

  final AttendanceRepository _repository;

  @override
  Future<Either<Failure, OvertimeModelResponse>> excute(
    PunchDirection input,
  ) => _repository.toggleOvertime(input);
}
