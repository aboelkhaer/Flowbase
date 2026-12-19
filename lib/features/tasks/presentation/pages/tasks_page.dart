import 'package:flowbase/exports.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

  Future<void> _open(BuildContext context, TaskModel task) async {
    final id = task.id;
    if (id == null) return;
    await Navigator.of(context).pushNamed(AppRoutes.taskDetails, arguments: id);
    if (context.mounted) await context.read<TasksCubit>().load(silent: true);
  }

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: AppStrings.tasks,
      subtitle: AppStrings.tasksSubtitle,
      icon: Icons.task_alt_rounded,
      body: Column(
        children: [
          BlocSelector<TasksCubit, TasksState, (TaskStatus?, bool)>(
            selector: (state) => (
              state.filter,
              state is TasksError && state.failure.isFeatureNotEnabled,
            ),
            builder: (context, selection) => switch (selection) {
              (_, true) => const SizedBox.shrink(),
              (final filter, false) => _StatusFilter(
                selected: filter,
                onSelected: context.read<TasksCubit>().filterBy,
              ),
            },
          ),
          Expanded(
            child: BlocBuilder<TasksCubit, TasksState>(
              builder: (context, state) => switch (state) {
                TasksLoading() => const LoadingPlaceholder(),
                TasksError(:final failure) => FailurePlaceholder(
                  failure: failure,
                  onRetry: () => context.read<TasksCubit>().load(),
                ),
                TasksLoaded(:final tasks) => RefreshIndicator(
                  onRefresh: () =>
                      context.read<TasksCubit>().load(silent: true),
                  child: tasks.data.isEmpty
                      ? const EmptyPlaceholder(
                          message: AppStrings.noTasks,
                          icon: Icons.task_alt_rounded,
                        )
                      : ListView.separated(
                          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                          itemCount: tasks.data.length,
                          separatorBuilder: (_, _) => SizedBox(height: 10.h),
                          itemBuilder: (context, index) {
                            final task = tasks.data[index];
                            return TaskTile(
                              task: task,
                              onTap: () => _open(context, task),
                            );
                          },
                        ),
                ),
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusFilter extends StatelessWidget {
  const _StatusFilter({required this.selected, required this.onSelected});

  final TaskStatus? selected;
  final ValueChanged<TaskStatus?> onSelected;

  @override
  Widget build(BuildContext context) {
    final options = <(TaskStatus?, String)>[
      (null, AppStrings.all),
      for (final status in TaskStatus.values) (status, status.label),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
      child: Row(
        children: [
          for (final (status, label) in options)
            Padding(
              padding: EdgeInsetsDirectional.only(end: 8.w),
              child: ChoiceChip(
                label: Text(label),
                selected: selected == status,
                onSelected: (_) => onSelected(status),
              ),
            ),
        ],
      ),
    );
  }
}
