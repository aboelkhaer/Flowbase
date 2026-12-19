import 'package:flowbase/exports.dart';

/// Titled soft card that groups related rows.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.title,
    required this.children,
    this.icon,
    this.trailing,
  });

  final String title;
  final IconData? icon;
  final Widget? trailing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: AppDecorations.softCard(context),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                if (icon != null) ...[
                  AccentIconChip(icon: icon!, size: 32, iconSize: 16),
                  SizedBox(width: 10.w),
                ],
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
            SizedBox(height: 8.h),
            ...children,
          ],
        ),
      ),
    );
  }
}
