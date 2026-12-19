import 'package:flowbase/exports.dart';

/// Grouped settings-style card with an uppercase section label.
class AppSectionCard extends StatelessWidget {
  const AppSectionCard({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 6.w, bottom: 10.h),
          child: Text(
            title.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: AppDecorations.muted(context),
            ),
          ),
        ),
        Material(
          color: AppDecorations.cardBg(context),
          shadowColor: Colors.black.withValues(alpha: 0.05),
          shape: RoundedRectangleBorder(
            borderRadius: AppDecorations.cardBorderRadius,
            side: BorderSide(color: AppDecorations.border(context)),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < children.length; i++) ...[
                children[i],
                if (i < children.length - 1)
                  Divider(
                    height: 1,
                    indent: 58.w,
                    endIndent: 14.w,
                    color: AppDecorations.border(context),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Nav row with accent chip + chevron, for settings and similar lists.
class AppNavTile extends StatelessWidget {
  const AppNavTile({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.subtitle,
    this.accent,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final Color? accent;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = accent ?? theme.colorScheme.primary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppDecorations.cardBorderRadius,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          child: Row(
            children: [
              AccentIconChip(icon: icon, color: color),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (subtitle case final text?) ...[
                      SizedBox(height: 2.h),
                      Text(
                        text,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppDecorations.muted(context),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              trailing ??
                  Icon(
                    Icons.chevron_right_rounded,
                    color: AppDecorations.muted(context),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
