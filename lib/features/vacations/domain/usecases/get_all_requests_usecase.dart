import 'package:flowbase/exports.dart';

class GetAllRequestsUseCase
    implements BaseUseCase<NoParams, AllRequestsModelResponse> {
  const GetAllRequestsUseCase(this._repository);

  final VacationsRepository _repository;

  @override
  Future<Either<Failure, AllRequestsModelResponse>> excute(NoParams input) =>
      _repository.getAllRequests();
}
