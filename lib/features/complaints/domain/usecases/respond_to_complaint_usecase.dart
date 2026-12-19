import 'package:flowbase/exports.dart';

class RespondToComplaintParams {
  const RespondToComplaintParams({
    required this.id,
    required this.accept,
    required this.note,
    required this.time,
  });

  final int id;
  final bool accept;
  final String note;
  final DateTime time;
}

class RespondToComplaintUseCase
    implements BaseUseCase<RespondToComplaintParams, String?> {
  const RespondToComplaintUseCase(this._repository);

  final ComplaintsRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(RespondToComplaintParams input) =>
      _repository.respond(
        id: input.id,
        status: input.accept ? RequestStatus.accepted : RequestStatus.rejected,
        note: input.note.trim(),
        time: input.time,
      );
}
