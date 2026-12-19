import 'package:flowbase/exports.dart';

class SendComplaintParams {
  const SendComplaintParams({required this.type, required this.note});

  final ComplaintType type;
  final String note;
}

class SendComplaintUseCase
    implements BaseUseCase<SendComplaintParams, String?> {
  const SendComplaintUseCase(this._repository);

  final ComplaintsRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(SendComplaintParams input) =>
      _repository.sendComplaint(type: input.type, note: input.note.trim());
}
