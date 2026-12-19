import 'package:flowbase/exports.dart';

abstract class TasksRepository {
  /// All tasks when [status] is null.
  Future<Either<Failure, TasksModelResponse>> getTasks(TaskStatus? status);

  Future<Either<Failure, TaskDetailsModelResponse>> getTask(int id);

  /// Returns the backend confirmation message.
  Future<Either<Failure, String?>> updateStatus({
    required int id,
    required TaskStatus status,
  });
}
