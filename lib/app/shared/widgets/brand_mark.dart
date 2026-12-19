import 'package:flowbase/exports.dart';

/// Gradient tile with the app logo — used on splash and sign-in.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size});

  final double? size;

  @override
  Widget build(BuildContext context) {
    final dimension = size ?? 88.r;
    return Container(
      width: dimension,
      height: dimension,
      padding: EdgeInsets.all(dimension * 0.16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(dimension * 0.28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.brandMarkGradient,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.4),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Image.asset(
        AppImages.logo,
        fit: BoxFit.contain,
        semanticLabel: AppStrings.appName,
      ),
    );
  }
}
