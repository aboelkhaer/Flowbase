import 'package:flowbase/exports.dart';

class SyncFitExpertProgramsUseCase
    implements BaseUseCase<NoParams, SyncProgramsModelResponse> {
  const SyncFitExpertProgramsUseCase(this._repository);

  final FitExpertRepository _repository;

  @override
  Future<Either<Failure, SyncProgramsModelResponse>> excute(NoParams input) =>
      _repository.syncPrograms();
}
