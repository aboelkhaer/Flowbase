import 'dart:io';

import 'package:flowbase/exports.dart';

/// Round profile photo with a camera badge. Shows the newly picked file
/// until it is saved.
class ProfilePhotoPicker extends StatelessWidget {
  const ProfilePhotoPicker({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.localPath,
    required this.onTap,
  });

  final String name;
  final String? imageUrl;
  final String? localPath;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = 104.r;
    final path = localPath;
    return Semantics(
      button: true,
      label: AppStrings.profilePhoto,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Stack(
          children: [
            path == null
                ? UserAvatar(name: name, imageUrl: imageUrl, size: size)
                : ClipOval(
                    child: Image.file(
                      File(path),
                      width: size,
                      height: size,
                      fit: BoxFit.cover,
                    ),
                  ),
            PositionedDirectional(
              end: 0,
              bottom: 0,
              child: CircleAvatar(
                radius: 16.r,
                backgroundColor: colorScheme.primary,
                child: Icon(
                  Icons.photo_camera_outlined,
                  size: 18.r,
                  color: colorScheme.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-width card picker for an ID image.
class IdImagePicker extends StatelessWidget {
  const IdImagePicker({
    super.key,
    required this.label,
    required this.imageUrl,
    required this.localPath,
    required this.onTap,
    this.onClear,
  });

  final String label;
  final String? imageUrl;
  final String? localPath;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  bool get _hasImage {
    if (localPath != null) return true;
    final url = imageUrl?.trim();
    return url != null && url.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final path = localPath;
    final height = 120.h;

    final Widget image;
    if (path != null) {
      image = Image.file(
        File(path),
        width: double.infinity,
        height: height,
        fit: BoxFit.cover,
      );
    } else if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      image = CustomCachedNetworkImage(
        imageUrl: imageUrl,
        width: double.infinity,
        height: height,
      );
    } else {
      image = SizedBox(
        width: double.infinity,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withValues(
              alpha: isDark ? 0.9 : 1,
            ),
            border: Border.all(color: AppDecorations.border(context)),
            borderRadius: AppDecorations.cardBorderRadius,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.add_a_photo_outlined,
                size: 26.r,
                color: theme.colorScheme.primary,
              ),
              SizedBox(height: 6.h),
              Text(
                AppStrings.tapToUpload,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppDecorations.muted(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: AppDecorations.cardBorderRadius,
            child: Ink(
              width: double.infinity,
              height: height,
              decoration: BoxDecoration(
                borderRadius: AppDecorations.cardBorderRadius,
                border: Border.all(color: AppDecorations.border(context)),
              ),
              child: ClipRRect(
                borderRadius: AppDecorations.cardBorderRadius,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    image,
                    if (_hasImage && onClear != null)
                      PositionedDirectional(
                        top: 6.r,
                        end: 6.r,
                        child: Material(
                          color: Colors.black.withValues(alpha: 0.55),
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: onClear,
                            child: SizedBox(
                              width: 28.r,
                              height: 28.r,
                              child: Icon(
                                Icons.close_rounded,
                                size: 16.r,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
