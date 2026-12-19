import 'package:flowbase/exports.dart';

class ComplaintTile extends StatelessWidget {
  const ComplaintTile({
    super.key,
    required this.complaint,
    this.showRequester = false,
    this.onRespond,
  });

  final ComplaintModel complaint;
  final bool showRequester;
  final VoidCallback? onRespond;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final type = complaint.complaintType;
    final mutedStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Card(
      child: Padding(
        padding: EdgeInsets.all(14.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  type?.icon ?? Icons.chat_bubble_outline_rounded,
                  size: 20.r,
                  color: theme.colorScheme.primary,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    showRequester
                        ? (complaint.userName ?? AppStrings.notAvailable)
                        : (type?.label ?? complaint.type ?? ''),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                StatusChip.request(complaint.requestStatus),
              ],
            ),
            if (showRequester)
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: Text(
                  [
                    type?.label ?? complaint.type,
                    complaint.section,
                  ].whereType<String>().join(' · '),
                  style: mutedStyle,
                ),
              ),
            if (complaint.userNote case final note?) ...[
              SizedBox(height: 8.h),
              Text(note, style: theme.textTheme.bodyMedium),
            ],
            if (complaint.reply case final reply?) ...[
              SizedBox(height: 8.h),
              Text('${AppStrings.managerReply}: $reply', style: mutedStyle),
            ],
            if (complaint.managerTime case final time?) ...[
              SizedBox(height: 4.h),
              Text(
                '${AppStrings.meetingTime}: ${AppFormatters.dateTime(time)}',
                style: mutedStyle,
              ),
            ],
            SizedBox(height: 8.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppFormatters.dateTime(complaint.createdAt),
                    style: mutedStyle,
                  ),
                ),
                if (onRespond != null)
                  FilledButton.tonal(
                    onPressed: onRespond,
                    child: const Text(AppStrings.respond),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
