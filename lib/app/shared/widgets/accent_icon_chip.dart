import 'package:flowbase/exports.dart';

/// Tinted rounded square with an icon — SST-style leading accent.
class AccentIconChip extends StatelessWidget {
  const AccentIconChip({
    super.key,
    required this.icon,
    this.color,
    this.size = 40,
    this.iconSize = 20,
  });

  final IconData icon;
  final Color? color;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final accent = color ?? Theme.of(context).colorScheme.primary;
    return Container(
      width: size.r,
      height: size.r,
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: AppDecorations.chipBorderRadius,
      ),
      child: Icon(icon, size: iconSize.r, color: accent),
    );
  }
}
