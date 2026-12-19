import 'package:flowbase/exports.dart';

/// Swipe to delete. Task notifications open the task when the employee can
/// read tasks.
class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.onDelete,
  });

  final NotificationModel notification;
  final VoidCallback onDelete;

  static IconData _iconFor(String? type) =>
      switch (type?.trim().toLowerCase()) {
        'vacation' => Icons.beach_access_outlined,
        'issue' => Icons.report_gmailerrorred_outlined,
        'complain' || 'complaint' => Icons.support_agent_outlined,
        'task' => Icons.task_alt_rounded,
        _ => Icons.notifications_none_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final access = context.select((SessionCubit cubit) => cubit.state.access);
    final taskId = notification.task?.id;
    final canOpenTask =
        taskId != null &&
        access.hasFeature(AppFeature.tasks) &&
        access.can(AppAbilities.readTasks);
    final isUnread = notification.read == false;

    return Dismissible(
      key: ValueKey('dismiss-${notification.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        color: theme.colorScheme.errorContainer,
        child: Icon(
          Icons.delete_outline_rounded,
          color: theme.colorScheme.onErrorContainer,
        ),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          foregroundColor: theme.colorScheme.onPrimaryContainer,
          child: Icon(_iconFor(notification.type)),
        ),
        title: Text(
          notification.title ?? notification.task?.title ?? '',
          style: TextStyle(
            fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (notification.body case final body?)
              Text(body, maxLines: 3, overflow: TextOverflow.ellipsis),
            if (notification.task?.dueDate case final dueDate?)
              Text('${AppStrings.dueDate}: ${AppFormatters.date(dueDate)}'),
            if (notification.createdAt case final createdAt?)
              Text(
                AppFormatters.dateTime(createdAt),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        isThreeLine: true,
        trailing: canOpenTask ? const Icon(Icons.chevron_right_rounded) : null,
        onTap: canOpenTask
            ? () => Navigator.of(
                context,
              ).pushNamed(AppRoutes.taskDetails, arguments: taskId)
            : null,
      ),
    );
  }
}
