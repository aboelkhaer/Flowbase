import 'package:flowbase/exports.dart';

part 'task_details_state.freezed.dart';

@freezed
sealed class TaskDetailsState with _$TaskDetailsState {
  const factory TaskDetailsState.loading() = TaskDetailsLoading;

  const factory TaskDetailsState.error(Failure failure) = TaskDetailsError;

  const factory TaskDetailsState.loaded(
    TaskModel task, {
    @Default(false) bool canUpdate,
    TaskStatus? updatingTo,
    UiMessage? message,
  }) = TaskDetailsLoaded;
}
