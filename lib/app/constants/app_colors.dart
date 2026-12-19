import 'package:flowbase/exports.dart';

abstract final class AppColors {
  // Brand — teal
  static const Color primary = Color(0xFF0D9488);
  static const Color primaryLight = Color(0xFF2DD4BF);
  static const Color secondary = Color(0xFF0F766E);

  // Semantic
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFDC2626);

  // Light theme (soft SST-like canvas)
  static const Color lightBackground = Color(0xFFF0F4F5);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightShimmerBase = Color(0xFFE2E8F0);
  static const Color lightShimmerHighlight = Color(0xFFF0F4F5);
  static const Color lightMuted = Color(0xFF64748B);
  static const Color lightOnSurface = Color(0xFF0F172A);

  // Dark theme
  static const Color darkBackground = Color(0xFF0A1214);
  static const Color darkSurface = Color(0xFF111C1E);
  static const Color darkBorder = Color(0xFF1F2E32);
  static const Color darkShimmerBase = Color(0xFF1F2E32);
  static const Color darkShimmerHighlight = Color(0xFF2A3C40);
  static const Color darkMuted = Color(0xFF94A3B8);

  /// Splash / sign-in hero gradient (deep teal).
  static const List<Color> brandGradient = [
    Color(0xFF042F2E),
    Color(0xFF0A3D3A),
    Color(0xFF0F766E),
    Color(0xFF0D9488),
  ];

  static const List<double> brandGradientStops = [0, 0.35, 0.7, 1];

  /// Brand mark tile on splash / sign-in.
  static const List<Color> brandMarkGradient = [
    Color(0xFF2DD4BF),
    Color(0xFF0D9488),
    Color(0xFF0F766E),
  ];
}
