import 'package:flowbase/exports.dart';

class TaskDetailsPage extends StatelessWidget {
  const TaskDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: AppStrings.taskDetails,
      icon: Icons.assignment_outlined,
      body: BlocConsumer<TaskDetailsCubit, TaskDetailsState>(
        listenWhen: (previous, current) =>
            current is TaskDetailsLoaded &&
            current.message != null &&
            !identical(
              previous is TaskDetailsLoaded ? previous.message : null,
              current.message,
            ),
        listener: (context, state) {
          if (state case TaskDetailsLoaded(message: final message?)) {
            showAppSnackBar(context, message.text, type: message.type);
          }
        },
        builder: (context, state) => switch (state) {
          TaskDetailsLoading() => const LoadingPlaceholder(),
          TaskDetailsError(:final failure) => FailurePlaceholder(
            failure: failure,
            onRetry: context.read<TaskDetailsCubit>().reload,
          ),
          TaskDetailsLoaded(:final task, :final canUpdate, :final updatingTo) =>
            _TaskDetailsBody(
              task: task,
              serverAllowsUpdate: canUpdate,
              updatingTo: updatingTo,
            ),
        },
      ),
    );
  }
}

class _TaskDetailsBody extends StatelessWidget {
  const _TaskDetailsBody({
    required this.task,
    required this.serverAllowsUpdate,
    required this.updatingTo,
  });

  final TaskModel task;
  final bool serverAllowsUpdate;
  final TaskStatus? updatingTo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canUpdate =
        context.select<SessionCubit, bool>(
          (cubit) => cubit.state.access.can(AppAbilities.updateTasks),
        ) ||
        serverAllowsUpdate;
    final assignees = task.assignees
        .map((assignee) => assignee.name)
        .whereType<String>()
        .join(', ');
    return ListView(
      padding: EdgeInsets.all(16.r),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                task.title ?? AppStrings.notAvailable,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            TaskStatusChip(task: task),
          ],
        ),
        if (task.description case final description?) ...[
          SizedBox(height: 12.h),
          Text(description, style: theme.textTheme.bodyLarge),
        ],
        SizedBox(height: 16.h),
        SectionCard(
          title: AppStrings.details,
          icon: Icons.info_outline_rounded,
          children: [
            InfoRow(
              label: AppStrings.dueDate,
              value: AppFormatters.date(task.dueDate),
            ),
            InfoRow(label: AppStrings.priority, value: task.displayPriority),
            InfoRow(label: AppStrings.section, value: task.section),
            InfoRow(label: AppStrings.createdBy, value: task.creator),
            InfoRow(label: AppStrings.assignees, value: assignees),
          ],
        ),
        SizedBox(height: 16.h),
        if (!canUpdate)
          Text(
            AppStrings.taskReadOnly,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          )
        else ...[
          Text(AppStrings.updateStatus, style: theme.textTheme.titleSmall),
          SizedBox(height: 8.h),
          SegmentedButton<TaskStatus>(
            segments: [
              for (final status in TaskStatus.values)
                ButtonSegment(
                  value: status,
                  label: Text(status.label),
                  icon: updatingTo == status
                      ? SizedBox.square(
                          dimension: 16.r,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : null,
                ),
            ],
            selected: {?task.taskStatus},
            emptySelectionAllowed: true,
            showSelectedIcon: false,
            onSelectionChanged: updatingTo != null
                ? null
                : (selection) {
                    if (selection.isEmpty) return;
                    context.read<TaskDetailsCubit>().updateStatus(
                      selection.first,
                    );
                  },
          ),
        ],
      ],
    );
  }
}
