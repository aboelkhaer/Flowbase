import 'package:flowbase/exports.dart';

/// Input is the status filter; null lists every task.
class GetTasksUseCase implements BaseUseCase<TaskStatus?, TasksModelResponse> {
  const GetTasksUseCase(this._repository);

  final TasksRepository _repository;

  @override
  Future<Either<Failure, TasksModelResponse>> excute(TaskStatus? input) =>
      _repository.getTasks(input);
}
