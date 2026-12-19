import 'package:flowbase/exports.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  Future<void> _confirmDeleteAll(BuildContext context) async {
    final userId = context.read<SessionCubit>().state.user?.id;
    if (userId == null) return;
    final confirmed = await showConfirmationDialog(
      context,
      title: AppStrings.clearAll,
      message: AppStrings.clearAllNotificationsConfirmation,
      confirmLabel: AppStrings.delete,
      isDestructive: true,
    );
    if (confirmed && context.mounted) {
      await context.read<NotificationsCubit>().deleteAll(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasItems = context.select(
      (NotificationsCubit cubit) => switch (cubit.state) {
        NotificationsLoaded(:final today, :final earlier) =>
          today.isNotEmpty || earlier.isNotEmpty,
        _ => false,
      },
    );
    return FeatureScaffold(
      title: AppStrings.notifications,
      icon: Icons.notifications_none_rounded,
      trailing: hasItems
          ? TextButton(
              onPressed: () => _confirmDeleteAll(context),
              child: Text(
                AppStrings.clearAll,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : null,
      body: BlocConsumer<NotificationsCubit, NotificationsState>(
        listener: (context, state) {
          if (state case NotificationsLoaded(:final actionError?)) {
            showAppSnackBar(context, actionError, type: SnackBarType.error);
          }
        },
        builder: (context, state) => switch (state) {
          NotificationsLoading() => const LoadingPlaceholder(),
          NotificationsError(:final failure) => FailurePlaceholder(
            failure: failure,
            onRetry: () => context.read<NotificationsCubit>().load(),
          ),
          NotificationsLoaded() => RefreshIndicator(
            onRefresh: () =>
                context.read<NotificationsCubit>().load(silent: true),
            child: state.today.isEmpty && state.earlier.isEmpty
                ? const EmptyPlaceholder(
                    message: AppStrings.noNotifications,
                    icon: Icons.notifications_off_outlined,
                  )
                : _NotificationsList(state: state),
          ),
        },
      ),
    );
  }
}

class _NotificationsList extends StatelessWidget {
  const _NotificationsList({required this.state});

  final NotificationsLoaded state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationsCubit>();
    Widget tile(NotificationModel notification) => NotificationTile(
      key: ValueKey(notification.id),
      notification: notification,
      onDelete: () => cubit.delete(notification),
    );

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 300) cubit.loadMore();
        return false;
      },
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        children: [
          if (state.today.isNotEmpty) ...[
            const _GroupHeader(AppStrings.today),
            ...state.today.map(tile),
          ],
          if (state.earlier.isNotEmpty) ...[
            const _GroupHeader(AppStrings.earlier),
            ...state.earlier.map(tile),
          ],
          if (state.isLoadingMore)
            Padding(
              padding: EdgeInsets.all(16.r),
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
      child: Text(
        title,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
