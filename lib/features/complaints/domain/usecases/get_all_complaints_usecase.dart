import 'package:flowbase/exports.dart';

class GetAllComplaintsUseCase
    implements BaseUseCase<NoParams, AllComplaintsModelResponse> {
  const GetAllComplaintsUseCase(this._repository);

  final ComplaintsRepository _repository;

  @override
  Future<Either<Failure, AllComplaintsModelResponse>> excute(NoParams input) =>
      _repository.getAllComplaints();
}
