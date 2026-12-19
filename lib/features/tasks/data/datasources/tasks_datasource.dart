import 'package:flowbase/exports.dart';

abstract class TasksRemoteDataSource {
  Future<TasksModelResponse> getTasks(String? status);

  Future<TaskDetailsModelResponse> getTask(int id);

  Future<MessageModelResponse> updateStatus(
    int id,
    TaskStatusRequestBody body,
  );
}

class TasksRemoteDataSourceImpl implements TasksRemoteDataSource {
  const TasksRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<TasksModelResponse> getTasks(String? status) =>
      _apiServices.getTasks(status);

  @override
  Future<TaskDetailsModelResponse> getTask(int id) => _apiServices.getTask(id);

  @override
  Future<MessageModelResponse> updateStatus(
    int id,
    TaskStatusRequestBody body,
  ) => _apiServices.updateTaskStatus(id, body);
}
