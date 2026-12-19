import 'dart:math' as math;

import 'package:flowbase/exports.dart';

/// Soft moving glow behind the splash brand mark.
class SplashAtmosphere extends StatelessWidget {
  const SplashAtmosphere({super.key, required this.pulse});

  final Animation<double> pulse;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulse,
      builder: (context, _) {
        final t = pulse.value;
        return CustomPaint(
          painter: _SplashAtmospherePainter(t),
          child: const SizedBox.expand(),
        );
      },
    );
  }
}

class _SplashAtmospherePainter extends CustomPainter {
  const _SplashAtmospherePainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.42);
    final base = math.min(size.width, size.height);

    final glow = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.primaryLight.withValues(alpha: 0.28 + 0.08 * t),
          AppColors.secondary.withValues(alpha: 0.12),
          Colors.transparent,
        ],
        stops: const [0, 0.45, 1],
      ).createShader(Rect.fromCircle(center: center, radius: base * 0.55));
    canvas.drawCircle(center, base * 0.55, glow);

    for (var i = 0; i < 3; i++) {
      final expand = 0.18 + i * 0.11 + 0.04 * t;
      final ring = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = Colors.white.withValues(alpha: 0.08 - i * 0.015);
      canvas.drawCircle(center, base * expand, ring);
    }

    final orb = Paint()
      ..color = AppColors.primaryLight.withValues(alpha: 0.14);
    canvas.drawCircle(
      Offset(size.width * 0.18, size.height * 0.18 + 12 * t),
      base * 0.12,
      orb,
    );
    canvas.drawCircle(
      Offset(size.width * 0.86, size.height * 0.72 - 10 * t),
      base * 0.16,
      orb..color = AppColors.secondary.withValues(alpha: 0.12),
    );
  }

  @override
  bool shouldRepaint(covariant _SplashAtmospherePainter oldDelegate) =>
      oldDelegate.t != t;
}
