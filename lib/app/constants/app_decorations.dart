import 'package:flowbase/exports.dart';

/// Shared radii, borders and shadows used across Soft-card screens.
abstract final class AppDecorations {
  static const double cardRadius = 18;
  static const double fieldRadius = 12;
  static const double chipRadius = 12;
  static const double heroBottomRadius = 24;

  static BorderRadius get cardBorderRadius => BorderRadius.circular(cardRadius);

  static BorderRadius get fieldBorderRadius =>
      BorderRadius.circular(fieldRadius);

  static BorderRadius get chipBorderRadius => BorderRadius.circular(chipRadius);

  static BorderRadius get heroBottomBorderRadius =>
      const BorderRadius.vertical(bottom: Radius.circular(heroBottomRadius));

  static Color border(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? AppColors.darkBorder : AppColors.lightBorder;
  }

  static Color muted(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? AppColors.darkMuted : AppColors.lightMuted;
  }

  static Color screenBg(BuildContext context) =>
      Theme.of(context).scaffoldBackgroundColor;

  static Color cardBg(BuildContext context) =>
      Theme.of(context).colorScheme.surface;

  static List<BoxShadow> cardShadow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.05),
        blurRadius: isDark ? 14 : 12,
        offset: const Offset(0, 4),
      ),
    ];
  }

  static BoxDecoration softCard(BuildContext context) => BoxDecoration(
    color: cardBg(context),
    borderRadius: cardBorderRadius,
    border: Border.all(color: border(context)),
    boxShadow: cardShadow(context),
  );

  static LinearGradient brandHeroGradient(
    BuildContext? context, {
    bool subtle = false,
  }) {
    if (subtle) {
      final isDark = context != null &&
          Theme.of(context).brightness == Brightness.dark;
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.primary.withValues(alpha: isDark ? 0.22 : 0.16),
          AppColors.primaryLight.withValues(alpha: isDark ? 0.08 : 0.07),
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
        ],
        stops: const [0, 0.45, 1],
      );
    }
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: AppColors.brandGradient,
      stops: AppColors.brandGradientStops,
    );
  }
}
