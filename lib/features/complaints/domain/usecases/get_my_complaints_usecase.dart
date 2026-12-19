import 'package:flowbase/exports.dart';

class GetMyComplaintsUseCase
    implements BaseUseCase<NoParams, List<ComplaintModel>> {
  const GetMyComplaintsUseCase(this._repository);

  final ComplaintsRepository _repository;

  @override
  Future<Either<Failure, List<ComplaintModel>>> excute(NoParams input) =>
      _repository.getMyComplaints();
}
