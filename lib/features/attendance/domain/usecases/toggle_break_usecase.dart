import 'package:flowbase/exports.dart';

class ToggleBreakUseCase implements BaseUseCase<PunchDirection, String?> {
  const ToggleBreakUseCase(this._repository);

  final AttendanceRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(PunchDirection input) =>
      _repository.toggleBreak(input);
}
