import 'package:flowbase/exports.dart';

/// Input is the task id.
class GetTaskUseCase implements BaseUseCase<int, TaskDetailsModelResponse> {
  const GetTaskUseCase(this._repository);

  final TasksRepository _repository;

  @override
  Future<Either<Failure, TaskDetailsModelResponse>> excute(int input) =>
      _repository.getTask(input);
}
