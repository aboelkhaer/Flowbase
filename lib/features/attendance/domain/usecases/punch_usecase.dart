import 'package:flowbase/exports.dart';

class PunchParams {
  const PunchParams({required this.direction, this.delayReason});

  final PunchDirection direction;

  /// Sent as `asked_note` after the backend asks why the clock-in is late.
  final String? delayReason;
}

class PunchUseCase implements BaseUseCase<PunchParams, AttendModelResponse> {
  const PunchUseCase(this._repository);

  final AttendanceRepository _repository;

  @override
  Future<Either<Failure, AttendModelResponse>> excute(PunchParams input) =>
      _repository.punch(
        direction: input.direction,
        askedNote: input.delayReason,
      );
}
