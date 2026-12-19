import 'package:flowbase/exports.dart';

class HomeLeaveCard extends StatelessWidget {
  const HomeLeaveCard({super.key, required this.leave});

  final HomeLeaveSnapshotModel leave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final balances = leave.balances;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          AppStrings.leaveBalances,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
          ),
        ),
        SizedBox(height: 10.h),
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18.r),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.vacations),
            child: Ink(
              decoration: AppDecorations.softCard(context),
              child: Padding(
                padding: EdgeInsets.all(14.r),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _Balance(
                            label: AppStrings.leaveRegularBalance,
                            value: '${balances?.regular ?? 0}',
                          ),
                        ),
                        Expanded(
                          child: _Balance(
                            label: AppStrings.leaveSickBalance,
                            value: '${balances?.sick ?? 0}',
                          ),
                        ),
                        Expanded(
                          child: _Balance(
                            label: AppStrings.leaveEmergencyBalance,
                            value: '${balances?.emergency ?? 0}',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Divider(height: 1, color: AppDecorations.border(context)),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppStrings.permissionHoursLeft,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppDecorations.muted(context),
                            ),
                          ),
                        ),
                        Text(
                          '${leave.permissionHoursRemaining ?? 0}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppStrings.pendingLeaveRequests,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppDecorations.muted(context),
                            ),
                          ),
                        ),
                        Text(
                          '${leave.pendingCount ?? 0}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 18.r,
                          color: AppDecorations.muted(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Balance extends StatelessWidget {
  const _Balance({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppDecorations.muted(context),
          ),
        ),
      ],
    );
  }
}
