import 'package:cached_network_image/cached_network_image.dart';
import 'package:flowbase/exports.dart';

/// Disk-cached network image with a shimmer placeholder.
///
/// Shows [fallback] when the URL is empty or the image fails to load.
class CustomCachedNetworkImage extends StatelessWidget {
  const CustomCachedNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.fallback,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    final Widget image = url == null || url.isEmpty
        ? _buildFallback(context)
        : CachedNetworkImage(
            imageUrl: url,
            width: width,
            height: height,
            fit: fit,
            placeholder: (_, _) => AppShimmer(
              child: ShimmerBox(width: width, height: height, radius: 0),
            ),
            errorWidget: (context, _, _) => _buildFallback(context),
          );

    final radius = borderRadius;
    return radius == null
        ? image
        : ClipRRect(borderRadius: radius, child: image);
  }

  Widget _buildFallback(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return fallback ??
        Container(
          width: width,
          height: height,
          color: colorScheme.surfaceContainerHighest,
          child: Icon(
            Icons.image_not_supported_outlined,
            color: colorScheme.onSurfaceVariant,
          ),
        );
  }
}
