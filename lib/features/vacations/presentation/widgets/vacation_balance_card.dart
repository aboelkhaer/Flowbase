import 'package:flowbase/exports.dart';

class VacationBalanceCard extends StatelessWidget {
  const VacationBalanceCard({super.key, required this.balance});

  final VacationBalanceModel balance;

  double _ratio(String? remaining, String? total) {
    final rem = double.tryParse(remaining?.trim() ?? '');
    final tot = double.tryParse(total?.trim() ?? '');
    if (rem == null || tot == null || tot <= 0) return 0;
    return (rem / tot).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final buckets = <({
      String label,
      String? remaining,
      String? total,
      IconData icon,
      Color color,
    })>[
      (
        label: AppStrings.annualLeave,
        remaining: balance.annualRemaining,
        total: balance.annualTotal,
        icon: Icons.calendar_month_rounded,
        color: theme.colorScheme.primary,
      ),
      if (balance.emergency case final bucket?)
        (
          label: AppStrings.leaveEmergency,
          remaining: bucket.remaining,
          total: bucket.total,
          icon: Icons.priority_high_rounded,
          color: AppColors.error,
        ),
      if (balance.sick case final bucket?)
        (
          label: AppStrings.leaveSick,
          remaining: bucket.remaining,
          total: bucket.total,
          icon: Icons.local_hospital_outlined,
          color: AppColors.warning,
        ),
      if (balance.regular case final bucket?)
        (
          label: AppStrings.leaveRegular,
          remaining: bucket.remaining,
          total: bucket.total,
          icon: Icons.beach_access_outlined,
          color: AppColors.success,
        ),
    ].where((b) => b.remaining != null || b.total != null).toList();

    final permission = balance.permission;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(
          color: Color.lerp(
            AppDecorations.border(context),
            theme.colorScheme.primary,
            isDark ? 0.28 : 0.16,
          )!,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(
              theme.colorScheme.surface,
              theme.colorScheme.primary,
              isDark ? 0.16 : 0.08,
            )!,
            theme.colorScheme.surface,
          ],
        ),
        boxShadow: AppDecorations.cardShadow(context),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: theme.colorScheme.primary.withValues(
                      alpha: isDark ? 0.2 : 0.12,
                    ),
                  ),
                  child: Icon(
                    Icons.account_balance_wallet_outlined,
                    color: theme.colorScheme.primary,
                    size: 20.r,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.leaveBalance,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.2,
                        ),
                      ),
                      if (balance.year case final year?)
                        Text(
                          '$year',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: AppDecorations.muted(context),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            if (buckets.isNotEmpty) ...[
              SizedBox(height: 14.h),
              LayoutBuilder(
                builder: (context, constraints) {
                  final gap = 10.w;
                  final tileWidth = buckets.length == 1
                      ? constraints.maxWidth
                      : (constraints.maxWidth - gap) / 2;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final bucket in buckets)
                        SizedBox(
                          width: tileWidth,
                          child: _BalanceTile(
                            label: bucket.label,
                            remaining: bucket.remaining,
                            total: bucket.total,
                            progress: _ratio(bucket.remaining, bucket.total),
                            icon: bucket.icon,
                            color: bucket.color,
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
            if (permission != null) ...[
              SizedBox(height: 12.h),
              _PermissionBar(permission: permission),
            ],
          ],
        ),
      ),
    );
  }
}

class _BalanceTile extends StatelessWidget {
  const _BalanceTile({
    required this.label,
    required this.remaining,
    required this.total,
    required this.progress,
    required this.icon,
    required this.color,
  });

  final String label;
  final String? remaining;
  final String? total;
  final double progress;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final value = total == null
        ? (remaining ?? AppStrings.notAvailable)
        : '${remaining ?? AppStrings.notAvailable} / $total';

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: isDark ? 0.72 : 0.95),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppDecorations.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28.r,
                height: 28.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withValues(alpha: isDark ? 0.2 : 0.12),
                ),
                child: Icon(icon, size: 14.r, color: color),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppDecorations.muted(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          SizedBox(height: 8.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6.h,
              backgroundColor: color.withValues(alpha: isDark ? 0.18 : 0.12),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}

class _PermissionBar extends StatelessWidget {
  const _PermissionBar({required this.permission});

  final PermissionHoursModel permission;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final used = double.tryParse(permission.used?.trim() ?? '') ?? 0;
    final limit =
        double.tryParse(permission.monthlyLimit?.trim() ?? '') ?? 0;
    final progress = limit <= 0 ? 0.0 : (used / limit).clamp(0.0, 1.0);
    final value = permission.monthlyLimit == null
        ? permission.used
        : '${permission.used ?? '0'} / ${permission.monthlyLimit} '
            '${AppStrings.hours}';

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.12 : 0.06),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.schedule_rounded,
                size: 18.r,
                color: theme.colorScheme.primary,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  AppStrings.permissionHours,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                value ?? AppStrings.notAvailable,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
          if (limit > 0) ...[
            SizedBox(height: 10.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6.h,
                backgroundColor: theme.colorScheme.primary.withValues(
                  alpha: isDark ? 0.18 : 0.12,
                ),
                valueColor: AlwaysStoppedAnimation(theme.colorScheme.primary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
