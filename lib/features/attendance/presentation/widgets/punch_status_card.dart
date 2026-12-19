import 'dart:async';

import 'package:flowbase/exports.dart';

/// Today's attendance snapshot: live clock, status, and punch metrics.
class PunchStatusCard extends StatelessWidget {
  const PunchStatusCard({super.key, required this.day});

  final CompanyDataModel day;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final (status, icon, color) = _status(day, theme);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: Color.lerp(
            AppDecorations.border(context),
            color,
            isDark ? 0.35 : 0.22,
          )!,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(
              theme.colorScheme.surface,
              color,
              isDark ? 0.18 : 0.1,
            )!,
            theme.colorScheme.surface,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: isDark ? 0.2 : 0.1),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 16.h),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  AppFormatters.displayDate(DateTime.now()),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppDecorations.muted(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: isDark ? 0.2 : 0.12),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(color: color.withValues(alpha: 0.35)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 7.r,
                        height: 7.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: color,
                          boxShadow: [
                            BoxShadow(
                              color: color.withValues(alpha: 0.55),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        _shortStatus(day),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            _StatusRing(color: color, icon: icon),
            SizedBox(height: 16.h),
            Text(
              status,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.25,
              ),
            ),
            SizedBox(height: 18.h),
            Row(
              children: [
                Expanded(
                  child: _MetricTile(
                    label: AppStrings.clockedInAt,
                    value: day.attendTime,
                    icon: Icons.login_rounded,
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: _MetricTile(
                    label: AppStrings.clockedOutAt,
                    value: day.leaveTime,
                    icon: Icons.logout_rounded,
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: _MetricTile(
                    label: AppStrings.timeWorked,
                    value: day.timeWorked ?? day.sinceClockIn,
                    icon: Icons.timer_outlined,
                  ),
                ),
              ],
            ),
            if (day.breakIn != null || day.overTimeIn != null) ...[
              SizedBox(height: 12.h),
              if (day.breakIn != null)
                _DetailLine(
                  icon: Icons.free_breakfast_outlined,
                  label: AppStrings.breakTime,
                  value: [day.breakIn, day.breakOut]
                      .whereType<String>()
                      .join(' – '),
                ),
              if (day.overTimeIn != null) ...[
                if (day.breakIn != null) SizedBox(height: 6.h),
                _DetailLine(
                  icon: Icons.more_time_rounded,
                  label: AppStrings.overtime,
                  value: [day.overTimeIn, day.overTimeOut]
                      .whereType<String>()
                      .join(' – '),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  static (String, IconData, Color) _status(
    CompanyDataModel day,
    ThemeData theme,
  ) {
    return switch (day) {
      CompanyDataModel(isOnOvertime: true) => (
        AppStrings.onOvertime,
        Icons.more_time_rounded,
        AppColors.primaryLight,
      ),
      CompanyDataModel(isOnBreak: true) => (
        AppStrings.onBreak,
        Icons.free_breakfast_outlined,
        AppColors.warning,
      ),
      CompanyDataModel(isOnShift: true) => (
        AppStrings.onShift,
        Icons.work_outline_rounded,
        AppColors.success,
      ),
      CompanyDataModel(hasClockedOut: true) => (
        AppStrings.shiftFinished,
        Icons.task_alt_rounded,
        theme.colorScheme.primary,
      ),
      _ => (
        AppStrings.notClockedIn,
        Icons.fingerprint_rounded,
        theme.colorScheme.primary,
      ),
    };
  }

  static String _shortStatus(CompanyDataModel day) {
    if (day.isOnOvertime) return AppStrings.overtime;
    if (day.isOnBreak) return AppStrings.breakTime;
    if (day.isOnShift) return AppStrings.shift;
    if (day.hasClockedOut) return AppStrings.done;
    return AppStrings.today;
  }
}

class _StatusRing extends StatelessWidget {
  const _StatusRing({required this.color, required this.icon});

  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: 168.r,
      height: 168.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 168.r,
            height: 168.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: SweepGradient(
                colors: [
                  color.withValues(alpha: 0.05),
                  color.withValues(alpha: isDark ? 0.45 : 0.35),
                  color.withValues(alpha: 0.08),
                  color.withValues(alpha: isDark ? 0.4 : 0.28),
                  color.withValues(alpha: 0.05),
                ],
              ),
            ),
          ),
          Container(
            width: 148.r,
            height: 148.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.surface,
              border: Border.all(
                color: color.withValues(alpha: 0.28),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: isDark ? 0.22 : 0.12),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 22.r),
                SizedBox(height: 6.h),
                const _LiveClock(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveClock extends StatefulWidget {
  const _LiveClock();

  @override
  State<_LiveClock> createState() => _LiveClockState();
}

class _LiveClockState extends State<_LiveClock> {
  late DateTime _now = DateTime.now();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hour = _now.hour % 12 == 0 ? 12 : _now.hour % 12;
    final minute = _now.minute.toString().padLeft(2, '0');
    final second = _now.second.toString().padLeft(2, '0');
    final period = _now.hour >= 12 ? 'PM' : 'AM';

    return Column(
      children: [
        Text(
          '$hour:$minute',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
            height: 1,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          '$second $period',
          style: theme.textTheme.labelMedium?.copyWith(
            color: AppDecorations.muted(context),
            fontWeight: FontWeight.w600,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String? value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: isDark ? 0.72 : 0.92),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppDecorations.border(context)),
      ),
      child: Column(
        children: [
          Icon(icon, size: 16.r, color: theme.colorScheme.primary),
          SizedBox(height: 6.h),
          Text(
            value?.trim().isNotEmpty == true ? value! : AppStrings.notAvailable,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: AppDecorations.muted(context),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 16.r, color: AppDecorations.muted(context)),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppDecorations.muted(context),
            ),
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
