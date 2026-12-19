import 'package:flowbase/exports.dart';
import 'package:shimmer/shimmer.dart';

/// Applies one synchronized shimmer animation to a skeleton layout.
///
/// Build the layout from [ShimmerBox]es.
class AppShimmer extends StatelessWidget {
  const AppShimmer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark
          ? AppColors.darkShimmerBase
          : AppColors.lightShimmerBase,
      highlightColor: isDark
          ? AppColors.darkShimmerHighlight
          : AppColors.lightShimmerHighlight,
      child: child,
    );
  }
}

/// Placeholder block; must be placed inside an [AppShimmer].
class ShimmerBox extends StatelessWidget {
  const ShimmerBox({super.key, this.width, this.height, this.radius});

  final double? width;
  final double? height;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius ?? 8.r),
      ),
    );
  }
}
