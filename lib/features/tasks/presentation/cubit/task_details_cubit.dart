import 'package:flowbase/exports.dart';

class TaskDetailsCubit extends Cubit<TaskDetailsState> {
  TaskDetailsCubit(this._getTaskUseCase, this._updateTaskStatusUseCase)
    : super(const TaskDetailsState.loading());

  final GetTaskUseCase _getTaskUseCase;
  final UpdateTaskStatusUseCase _updateTaskStatusUseCase;

  late int _taskId;

  Future<void> reload() => load(_taskId);

  Future<void> load(int id, {bool silent = false}) async {
    _taskId = id;
    final hadData = state is TaskDetailsLoaded;
    if (!silent || !hadData) emit(const TaskDetailsState.loading());
    final result = await _getTaskUseCase.excute(id);
    if (isClosed) return;
    switch (result) {
      case Right(
        value: TaskDetailsModelResponse(data: final task?, :final canUpdate),
      ):
        emit(TaskDetailsState.loaded(task, canUpdate: canUpdate ?? false));
      case Right():
        if (!hadData) {
          emit(TaskDetailsState.error(DataSource.notFound.getFailure()));
        }
      case Left(value: final failure):
        if (!silent || !hadData) emit(TaskDetailsState.error(failure));
    }
  }

  Future<void> updateStatus(TaskStatus status) async {
    final current = state;
    if (current is! TaskDetailsLoaded || current.updatingTo != null) return;
    emit(current.copyWith(updatingTo: status, message: null));
    final result = await _updateTaskStatusUseCase.excute(
      UpdateTaskStatusParams(id: _taskId, status: status),
    );
    if (isClosed) return;
    switch (result) {
      case Left(value: final failure):
        emit(
          current.copyWith(
            updatingTo: null,
            message: UiMessage.error(failure.message),
          ),
        );
      case Right(value: final message):
        emit(
          current.copyWith(
            task: current.task.copyWith(status: status.apiValue, statusLabel: null),
            updatingTo: null,
            message: UiMessage.success(message ?? AppStrings.taskUpdated),
          ),
        );
    }
  }
}
