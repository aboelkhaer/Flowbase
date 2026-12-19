import 'package:flowbase/exports.dart';

class TasksRepositoryImpl implements TasksRepository {
  const TasksRepositoryImpl(this._remoteDataSource, this._networkInfo);

  final TasksRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, TasksModelResponse>> getTasks(TaskStatus? status) =>
      guardRemoteCall(
        _networkInfo,
        () => _remoteDataSource.getTasks(status?.apiValue),
      );

  @override
  Future<Either<Failure, TaskDetailsModelResponse>> getTask(int id) =>
      guardRemoteCall(_networkInfo, () => _remoteDataSource.getTask(id));

  @override
  Future<Either<Failure, String?>> updateStatus({
    required int id,
    required TaskStatus status,
  }) => guardRemoteCall(
    _networkInfo,
    () async => (await _remoteDataSource.updateStatus(
      id,
      TaskStatusRequestBody(status: status.apiValue),
    )).message,
  );
}
