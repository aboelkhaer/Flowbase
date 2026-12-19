import 'package:flowbase/exports.dart';

class UpdateTaskStatusParams {
  const UpdateTaskStatusParams({required this.id, required this.status});

  final int id;
  final TaskStatus status;
}

class UpdateTaskStatusUseCase
    implements BaseUseCase<UpdateTaskStatusParams, String?> {
  const UpdateTaskStatusUseCase(this._repository);

  final TasksRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(UpdateTaskStatusParams input) =>
      _repository.updateStatus(id: input.id, status: input.status);
}
