import 'package:flowbase/exports.dart';

/// Greeting hero with shortcuts and an inline punch quick-action.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.onOpenNotifications});

  final VoidCallback onOpenNotifications;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final user = context.select((SessionCubit cubit) => cubit.state.user);
    final access = context.select((SessionCubit cubit) => cubit.state.access);
    final unread = context.select(
      (HomeCubit cubit) => switch (cubit.state) {
        HomeLoaded(:final data) => data.unreadNotifications ?? 0,
        _ => 0,
      },
    );
    final name = user?.name.trim() ?? '';
    final company = user?.company?.name;
    final role = user?.primaryRole;
    final showPunch = access.hasFeature(AppFeature.attendance);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(
          color: Color.lerp(
            AppDecorations.border(context),
            theme.colorScheme.primary,
            isDark ? 0.28 : 0.18,
          )!,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(
              theme.colorScheme.surface,
              theme.colorScheme.primary,
              isDark ? 0.2 : 0.1,
            )!,
            theme.colorScheme.surface,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(
              alpha: isDark ? 0.14 : 0.08,
            ),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -28.r,
            top: -36.r,
            child: IgnorePointer(
              child: Container(
                width: 120.r,
                height: 120.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.colorScheme.primary.withValues(
                    alpha: isDark ? 0.16 : 0.1,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 14.w, 14.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.profile),
                      child: Container(
                        padding: EdgeInsets.all(2.r),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.colorScheme.primary.withValues(
                              alpha: 0.45,
                            ),
                            width: 1.5,
                          ),
                        ),
                        child: UserAvatar(name: name, size: 48.r),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _greeting(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppDecorations.muted(context),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          if (name.isNotEmpty)
                            Text(
                              name,
                              maxLines: 1,
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                                height: 1.15,
                              ),
                            ),
                          if (company != null || role != null) ...[
                            SizedBox(height: 8.h),
                            Wrap(
                              spacing: 6.w,
                              runSpacing: 6.h,
                              children: [
                                if (company != null)
                                  _MetaChip(
                                    icon: Icons.apartment_rounded,
                                    label: company,
                                  ),
                                if (role != null)
                                  _MetaChip(
                                    icon: Icons.badge_outlined,
                                    label: role,
                                  ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    _HeaderAction(
                      tooltip: AppStrings.notifications,
                      onPressed: onOpenNotifications,
                      child: Badge(
                        isLabelVisible: unread > 0,
                        label: Text(unread > 99 ? '99+' : '$unread'),
                        child: Icon(
                          Icons.notifications_none_rounded,
                          size: 20.r,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    _HeaderAction(
                      tooltip: AppStrings.settings,
                      onPressed: () =>
                          Navigator.of(context).pushNamed(AppRoutes.settings),
                      child: Icon(
                        Icons.settings_outlined,
                        size: 20.r,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                if (showPunch) ...[
                  SizedBox(height: 10.h),
                  const _HomePunchQuickAction(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return AppStrings.goodMorning;
    if (hour < 18) return AppStrings.goodAfternoon;
    return AppStrings.goodEvening;
  }
}

class _HomePunchQuickAction extends StatelessWidget {
  const _HomePunchQuickAction();

  bool _isLocationFailure(Failure failure) =>
      failure.code == DataSource.locationServiceDisabled.code ||
      failure.code == DataSource.locationPermissionDenied.code;

  Future<void> _onFeedback(BuildContext context, PunchFeedback feedback) async {
    final cubit = context.read<PunchCubit>();
    switch (feedback) {
      case PunchSucceeded(:final message):
        showAppSnackBar(context, message, type: SnackBarType.success);
      case PunchFailed(:final failure):
        showAppSnackBar(
          context,
          failure.message,
          type: SnackBarType.error,
          action: _isLocationFailure(failure)
              ? SnackBarAction(
                  label: AppStrings.openSettings,
                  textColor: Colors.white,
                  onPressed: () => cubit.openLocationSettings(failure),
                )
              : null,
        );
      case DelayReasonRequired(:final delayMinutes):
        final reason = await DelayReasonSheet.show(
          context,
          delayMinutes: delayMinutes,
        );
        if (reason != null) {
          await cubit.perform(PunchAction.clockIn, delayReason: reason);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocConsumer<PunchCubit, PunchState>(
      listenWhen: (previous, current) =>
          current is PunchReady && current.feedback != null,
      listener: (context, state) {
        if (state case PunchReady(:final feedback?)) {
          _onFeedback(context, feedback);
        }
      },
      builder: (context, state) {
        return switch (state) {
          PunchLoading() => Padding(
            padding: EdgeInsets.only(top: 10.h),
            child: const LinearProgressIndicator(minHeight: 2),
          ),
          PunchError(:final failure) => failure.isFeatureNotEnabled
              ? const SizedBox.shrink()
              : Padding(
                  padding: EdgeInsets.only(top: 10.h),
                  child: _PunchPanel(
                    child: Row(
                      children: [
                        Icon(
                          Icons.cloud_off_rounded,
                          size: 18.r,
                          color: theme.colorScheme.error,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            failure.message,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                        TextButton(
                          onPressed: () => context.read<PunchCubit>().load(),
                          child: const Text(AppStrings.retry),
                        ),
                      ],
                    ),
                  ),
                ),
          PunchReady(:final day, :final busyAction) => Padding(
            padding: EdgeInsets.only(top: 10.h),
            child: _PunchPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 10.r,
                        height: 10.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _statusColor(day),
                          boxShadow: [
                            BoxShadow(
                              color: _statusColor(day).withValues(alpha: 0.45),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          _statusLabel(day),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (day.timeWorked case final worked?
                          when worked.isNotEmpty)
                        Text(
                          worked,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: AppDecorations.muted(context),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                  if (_primaryAction(day) case final action?) ...[
                    SizedBox(height: 12.h),
                    SizedBox(
                      height: 44.h,
                      child: FilledButton.icon(
                        onPressed: busyAction != null
                            ? null
                            : () => context.read<PunchCubit>().perform(action),
                        style: FilledButton.styleFrom(
                          backgroundColor: _actionColor(action, theme),
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: _actionColor(
                            action,
                            theme,
                          ).withValues(alpha: isDark ? 0.35 : 0.45),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        icon: busyAction == action
                            ? SizedBox.square(
                                dimension: 18.r,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Icon(action.icon, size: 18.r),
                        label: Text(
                          action.label,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        };
      },
    );
  }

  static PunchAction? _primaryAction(CompanyDataModel day) {
    if (!day.hasClockedIn) return PunchAction.clockIn;
    if (day.isOnBreak) return PunchAction.endBreak;
    if (day.isOnShift) return PunchAction.clockOut;
    if (day.isOnOvertime) return PunchAction.endOvertime;
    if (day.canStartOvertime) return PunchAction.startOvertime;
    return null;
  }

  static String _statusLabel(CompanyDataModel day) {
    if (!day.hasClockedIn) return AppStrings.notClockedIn;
    if (day.isOnBreak) return AppStrings.onBreak;
    if (day.isOnShift) return AppStrings.onShift;
    if (day.isOnOvertime) return AppStrings.onOvertime;
    if (day.canStartOvertime) return AppStrings.shiftFinished;
    return AppStrings.shiftFinished;
  }

  static Color _statusColor(CompanyDataModel day) {
    if (!day.hasClockedIn) return AppColors.warning;
    if (day.isOnBreak) return AppColors.warning;
    if (day.isOnShift) return AppColors.success;
    if (day.isOnOvertime) return AppColors.primaryLight;
    return AppColors.darkMuted;
  }

  static Color _actionColor(PunchAction action, ThemeData theme) {
    return switch (action) {
      PunchAction.clockIn || PunchAction.endBreak => AppColors.success,
      PunchAction.clockOut => AppColors.error,
      PunchAction.startOvertime || PunchAction.endOvertime =>
        theme.colorScheme.primary,
      _ => theme.colorScheme.primary,
    };
  }
}

class _PunchPanel extends StatelessWidget {
  const _PunchPanel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: isDark ? 0.72 : 0.88),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppDecorations.border(context)),
      ),
      child: child,
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12.r, color: theme.colorScheme.primary),
          SizedBox(width: 4.w),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 120.w),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.tooltip,
    required this.onPressed,
    required this.child,
  });

  final String tooltip;
  final VoidCallback onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.92),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 38.r,
            height: 38.r,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
