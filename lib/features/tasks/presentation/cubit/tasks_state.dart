import 'package:flowbase/exports.dart';

part 'tasks_state.freezed.dart';

@freezed
sealed class TasksState with _$TasksState {
  const factory TasksState.loading({TaskStatus? filter}) = TasksLoading;

  const factory TasksState.error(Failure failure, {TaskStatus? filter}) =
      TasksError;

  const factory TasksState.loaded(
    TasksModelResponse tasks, {
    TaskStatus? filter,
  }) = TasksLoaded;
}
