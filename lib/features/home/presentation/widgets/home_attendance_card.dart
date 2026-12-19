import 'package:flowbase/exports.dart';

class HomeAttendanceCard extends StatelessWidget {
  const HomeAttendanceCard({super.key, required this.attendance});

  final HomeAttendanceSnapshotModel attendance;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = attendance.status ?? '';
    final statusLabel = switch (status) {
      'present' => AppStrings.attendanceStatusPresent,
      'on_leave' => AppStrings.attendanceStatusOnLeave,
      _ => AppStrings.attendanceStatusAbsent,
    };
    final statusColor = switch (status) {
      'present' => AppColors.success,
      'on_leave' => AppColors.warning,
      _ => AppColors.error,
    };
    final shift = attendance.shift;
    final shiftText = [
      ?shift?.name,
      if (shift?.startsAt != null && shift?.endsAt != null)
        '${shift!.startsAt} – ${shift.endsAt}',
    ].join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          AppStrings.todayAttendance,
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
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.punch),
            child: Ink(
              decoration: AppDecorations.softCard(context),
              child: Padding(
                padding: EdgeInsets.all(14.r),
                child: Row(
                  children: [
                    Container(
                      width: 44.r,
                      height: 44.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: statusColor.withValues(alpha: 0.14),
                      ),
                      child: Icon(
                        Icons.fingerprint_rounded,
                        color: statusColor,
                        size: 22.r,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            statusLabel,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: statusColor,
                            ),
                          ),
                          if (shiftText.isNotEmpty) ...[
                            SizedBox(height: 4.h),
                            Text(
                              '${AppStrings.shiftLabel}: $shiftText',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppDecorations.muted(context),
                              ),
                            ),
                          ],
                          if (attendance.workDate case final date?) ...[
                            SizedBox(height: 2.h),
                            Text(
                              AppFormatters.date(date),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: AppDecorations.muted(context),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: AppDecorations.muted(context),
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
