import 'dart:math' as math;

import 'package:flowbase/exports.dart';

/// Branded top panel for the sign-in screen.
class SignInHero extends StatelessWidget {
  const SignInHero({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Keep the hero readable on short phones without eating the form.
    final height = math.max(240.h, math.min(320.h, 0.34.sh));

    return SizedBox(
      height: height,
      width: double.infinity,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.brandGradient,
            stops: AppColors.brandGradientStops,
          ),
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: _HeroGlow()),
            SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(28.w, 20.h, 28.w, 36.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BrandMark(size: 64.r),
                    const Spacer(),
                    Text(
                      AppStrings.appName,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.4,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      AppStrings.welcomeBack,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                        height: 1.15,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      AppStrings.signInSubtitle,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withValues(alpha: 0.72),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroGlow extends StatelessWidget {
  const _HeroGlow();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _HeroGlowPainter(), child: const SizedBox.expand());
  }
}

class _HeroGlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.primaryLight.withValues(alpha: 0.28),
          AppColors.secondary.withValues(alpha: 0.1),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.82, size.height * 0.18),
          radius: size.width * 0.55,
        ),
      );
    canvas.drawRect(Offset.zero & size, paint);

    final orb = Paint()..color = AppColors.primaryLight.withValues(alpha: 0.12);
    canvas.drawCircle(
      Offset(size.width * 0.12, size.height * 0.72),
      size.width * 0.22,
      orb,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
