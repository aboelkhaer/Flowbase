import 'package:flowbase/exports.dart';

class AttendanceHistoryPage extends StatelessWidget {
  const AttendanceHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: AppStrings.myAttendance,
      subtitle: AppStrings.myAttendanceSubtitle,
      icon: Icons.calendar_month_outlined,
      body: BlocBuilder<AttendanceHistoryCubit, AttendanceHistoryState>(
        builder: (context, state) => switch (state) {
          AttendanceHistoryLoading() => const LoadingPlaceholder(),
          AttendanceHistoryError(:final failure) => FailurePlaceholder(
            failure: failure,
            onRetry: () => context.read<AttendanceHistoryCubit>().load(),
          ),
          AttendanceHistoryLoaded(:final data) => RefreshIndicator(
            onRefresh: () =>
                context.read<AttendanceHistoryCubit>().load(silent: true),
            child: data.records.isEmpty
                ? const EmptyPlaceholder(
                    message: AppStrings.noAttendanceRecords,
                    icon: Icons.event_busy_outlined,
                  )
                : ListView.separated(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                    itemCount: data.records.length + 1,
                    separatorBuilder: (_, _) => SizedBox(height: 10.h),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return StatTile(
                          icon: Icons.event_available_outlined,
                          label: AppStrings.monthlyAttendance,
                          value: AppFormatters.percent(data.percentage),
                          color: AppColors.success,
                        );
                      }
                      return AttendanceRecordTile(
                        record: data.records[index - 1],
                      );
                    },
                  ),
          ),
        },
      ),
    );
  }
}
