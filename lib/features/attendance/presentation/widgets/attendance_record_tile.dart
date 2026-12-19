import 'package:flowbase/exports.dart';

/// One day of attendance. Tapping opens the details and the correction
/// request.
class AttendanceRecordTile extends StatelessWidget {
  const AttendanceRecordTile({super.key, required this.record});

  final AttendanceRecordModel record;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasDelay = _hasValue(record.delay);
    return Card(
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        title: Text(
          AppFormatters.dayDate(record.date),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${AppStrings.attendedAt} ${record.attend ?? AppStrings.notAvailable}'
          '   ${AppStrings.leftAt} ${record.leave ?? AppStrings.notAvailable}',
        ),
        trailing: hasDelay
            ? StatusChip(
                label: '${AppStrings.delay}: ${record.delay}',
                color: AppColors.warning,
              )
            : Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurfaceVariant,
              ),
        onTap: () => AttendanceRecordSheet.show(context, record: record),
      ),
    );
  }

  static bool _hasValue(String? value) {
    final text = value?.trim();
    if (text == null || text.isEmpty) return false;
    return !RegExp(r'^[0:\s]+$').hasMatch(text);
  }
}
