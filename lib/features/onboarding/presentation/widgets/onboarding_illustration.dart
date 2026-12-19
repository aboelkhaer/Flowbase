import 'dart:math' as math;

import 'package:flowbase/exports.dart';

/// Stylized composition for one onboarding page — no image assets needed.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({super.key, required this.slide});

  final OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AspectRatio(
      aspectRatio: 1.05,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size.infinite,
            painter: _BackdropPainter(
              accent: slide.accent,
              isDark: isDark,
            ),
          ),
          Container(
            width: 148.r,
            height: 148.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  slide.accent,
                  Color.lerp(slide.accent, AppColors.secondary, 0.45)!,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: slide.accent.withValues(alpha: 0.35),
                  blurRadius: 32,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Icon(slide.icon, size: 64.r, color: Colors.white),
          ),
          Positioned(
            top: 28.h,
            right: 36.w,
            child: _FloatingChip(
              icon: slide.secondaryIcon,
              accent: slide.accent,
            ),
          ),
          Positioned(
            bottom: 36.h,
            left: 28.w,
            child: _FloatingChip(
              icon: Icons.check_circle_rounded,
              accent: AppColors.success,
              compact: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingChip extends StatelessWidget {
  const _FloatingChip({
    required this.icon,
    required this.accent,
    this.compact = false,
  });

  final IconData icon;
  final Color accent;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = compact ? 48.r : 56.r;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: theme.brightness == Brightness.dark
              ? AppColors.darkBorder
              : AppColors.lightBorder,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Icon(icon, color: accent, size: compact ? 22.r : 26.r),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  const _BackdropPainter({required this.accent, required this.isDark});

  final Color accent;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.42;

    final wash = Paint()
      ..shader = RadialGradient(
        colors: [
          accent.withValues(alpha: isDark ? 0.28 : 0.18),
          accent.withValues(alpha: 0.04),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 1.35));
    canvas.drawCircle(center, radius * 1.35, wash);

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = accent.withValues(alpha: isDark ? 0.28 : 0.2);
    canvas.drawCircle(center, radius, ring);
    canvas.drawCircle(center, radius * 0.72, ring);

    final dash = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..color = accent.withValues(alpha: 0.35);
    final rect = Rect.fromCircle(center: center, radius: radius * 1.08);
    canvas.drawArc(rect, -0.9, 1.1, false, dash);
    canvas.drawArc(rect, 1.4, 0.9, false, dash);
  }

  @override
  bool shouldRepaint(covariant _BackdropPainter oldDelegate) =>
      oldDelegate.accent != accent || oldDelegate.isDark != isDark;
}
