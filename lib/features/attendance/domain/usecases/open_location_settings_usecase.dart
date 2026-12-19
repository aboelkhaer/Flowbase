import 'package:flowbase/exports.dart';

class OpenLocationSettingsUseCase implements BaseUseCase<LocationIssue, Unit> {
  const OpenLocationSettingsUseCase(this._repository);

  final AttendanceRepository _repository;

  @override
  Future<Either<Failure, Unit>> excute(LocationIssue input) async {
    await _repository.openLocationSettings(input);
    return const Right(unit);
  }
}
