import 'package:flowbase/exports.dart';

/// Label on the start, value on the end. Missing values show a dash.
class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.label, this.value, this.icon});

  final String label;
  final String? value;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = value;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20.r, color: theme.colorScheme.onSurfaceVariant),
            SizedBox(width: 12.w),
          ],
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Flexible(
            child: Text(
              text == null || text.trim().isEmpty
                  ? AppStrings.notAvailable
                  : text,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
