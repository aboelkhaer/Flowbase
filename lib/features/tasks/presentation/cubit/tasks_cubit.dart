import 'package:flowbase/exports.dart';

class TasksCubit extends Cubit<TasksState> {
  TasksCubit(this._getTasksUseCase) : super(const TasksState.loading());

  final GetTasksUseCase _getTasksUseCase;

  Future<void> filterBy(TaskStatus? filter) => _fetch(filter, silent: false);

  Future<void> load({bool silent = false}) =>
      _fetch(state.filter, silent: silent);

  Future<void> _fetch(TaskStatus? filter, {required bool silent}) async {
    final hadData = state is TasksLoaded;
    if (!silent || !hadData) emit(TasksState.loading(filter: filter));
    final result = await _getTasksUseCase.excute(filter);
    if (isClosed || state.filter != filter) return;
    result.fold((failure) {
      if (silent && hadData) return;
      emit(TasksState.error(failure, filter: filter));
    }, (tasks) => emit(TasksState.loaded(tasks, filter: filter)));
  }
}
