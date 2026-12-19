import 'package:flowbase/exports.dart';

/// Primary punch CTA plus compact secondary actions for break / overtime.
class PunchActions extends StatelessWidget {
  const PunchActions({super.key, required this.day, required this.busyAction});

  final CompanyDataModel day;
  final PunchAction? busyAction;

  PunchAction? get _primary {
    if (!day.hasClockedIn) return PunchAction.clockIn;
    if (day.isOnBreak) return PunchAction.endBreak;
    if (day.isOnShift) return PunchAction.clockOut;
    if (day.isOnOvertime) return PunchAction.endOvertime;
    if (day.canStartOvertime) return PunchAction.startOvertime;
    return null;
  }

  Color _colorFor(PunchAction action, ThemeData theme) => switch (action) {
    PunchAction.clockIn || PunchAction.endBreak => AppColors.success,
    PunchAction.clockOut => AppColors.error,
    PunchAction.startBreak => AppColors.warning,
    PunchAction.startOvertime || PunchAction.endOvertime =>
      theme.colorScheme.primary,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cubit = context.read<PunchCubit>();
    final primary = _primary;
    final isBusy = busyAction != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (primary != null)
          _PrimaryPunchButton(
            action: primary,
            color: _colorFor(primary, theme),
            isLoading: busyAction == primary,
            enabled: !isBusy || busyAction == primary,
            onPressed: () => cubit.perform(primary),
          )
        else
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(color: AppDecorations.border(context)),
              color: theme.colorScheme.surface,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.task_alt_rounded,
                  color: theme.colorScheme.primary,
                  size: 22.r,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    AppStrings.shiftFinished,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (day.isOnShift && !day.isOnBreak) ...[
          SizedBox(height: 12.h),
          _SecondaryActionButton(
            action: PunchAction.startBreak,
            color: AppColors.warning,
            isLoading: busyAction == PunchAction.startBreak,
            enabled: !isBusy,
            onPressed: () => cubit.perform(PunchAction.startBreak),
          ),
        ],
        if (day.hasClockedOut && !day.isOnOvertime) ...[
          SizedBox(height: 12.h),
          if (day.canStartOvertime)
            _SecondaryActionButton(
              action: PunchAction.startOvertime,
              color: theme.colorScheme.primary,
              isLoading: busyAction == PunchAction.startOvertime,
              enabled: !isBusy,
              onPressed: () => cubit.perform(PunchAction.startOvertime),
            )
          else
            Container(
              padding: EdgeInsets.all(14.r),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.r),
                color: theme.colorScheme.surface.withValues(
                  alpha: isDark ? 0.7 : 1,
                ),
                border: Border.all(color: AppDecorations.border(context)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    size: 18.r,
                    color: AppDecorations.muted(context),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      AppStrings.overtimeLocked,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppDecorations.muted(context),
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
        SizedBox(height: 14.h),
        OutlinedButton.icon(
          onPressed: () =>
              Navigator.of(context).pushNamed(AppRoutes.attendanceHistory),
          icon: const Icon(Icons.history_rounded),
          label: const Text(AppStrings.myAttendance),
        ),
      ],
    );
  }
}

class _PrimaryPunchButton extends StatelessWidget {
  const _PrimaryPunchButton({
    required this.action,
    required this.color,
    required this.isLoading,
    required this.enabled,
    required this.onPressed,
  });

  final PunchAction action;
  final Color color;
  final bool isLoading;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled && !isLoading ? onPressed : null,
        borderRadius: BorderRadius.circular(22.r),
        child: Ink(
          height: 64.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(color, Colors.white, isDark ? 0.12 : 0.08)!,
                color,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: isDark ? 0.35 : 0.28),
                blurRadius: 22,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: isLoading
                  ? SizedBox.square(
                      key: const ValueKey('loading'),
                      dimension: 24.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    )
                  : Row(
                      key: ValueKey(action),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(action.icon, color: Colors.white, size: 22.r),
                        SizedBox(width: 10.w),
                        Text(
                          action.label,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SecondaryActionButton extends StatelessWidget {
  const _SecondaryActionButton({
    required this.action,
    required this.color,
    required this.isLoading,
    required this.enabled,
    required this.onPressed,
  });

  final PunchAction action;
  final Color color;
  final bool isLoading;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return OutlinedButton(
      onPressed: enabled && !isLoading ? onPressed : null,
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color.withValues(alpha: 0.45)),
        backgroundColor: color.withValues(alpha: isDark ? 0.12 : 0.06),
        minimumSize: Size.fromHeight(50.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      child: isLoading
          ? SizedBox.square(
              dimension: 20.r,
              child: CircularProgressIndicator(strokeWidth: 2, color: color),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(action.icon, size: 20.r),
                SizedBox(width: 8.w),
                Text(
                  action.label,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
    );
  }
}
