import 'package:flowbase/exports.dart';

/// Small tinted label for a status.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, required this.color});

  StatusChip.request(RequestStatus status, {super.key})
    : label = status.label,
      color = status.color;

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
