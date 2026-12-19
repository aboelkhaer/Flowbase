import 'package:flowbase/exports.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, this.onTap});

  final TaskModel task;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(14.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      task.title ?? AppStrings.notAvailable,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  TaskStatusChip(task: task),
                ],
              ),
              if (task.description case final description?) ...[
                SizedBox(height: 6.h),
                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
              SizedBox(height: 8.h),
              Wrap(
                spacing: 12.w,
                runSpacing: 4.h,
                children: [
                  if (task.dueDate case final dueDate?)
                    _Meta(
                      icon: Icons.event_outlined,
                      text: AppFormatters.date(dueDate),
                      style: mutedStyle,
                    ),
                  if (task.displayPriority case final priority?)
                    _Meta(
                      icon: Icons.flag_outlined,
                      text: priority,
                      style: mutedStyle,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text, this.style});

  final IconData icon;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14.r, color: style?.color),
        SizedBox(width: 4.w),
        Text(text, style: style),
      ],
    );
  }
}

class TaskStatusChip extends StatelessWidget {
  const TaskStatusChip({super.key, required this.task});

  final TaskModel task;

  @override
  Widget build(BuildContext context) {
    return StatusChip(
      label: task.displayStatus,
      color: task.taskStatus?.color ?? Theme.of(context).colorScheme.outline,
    );
  }
}
