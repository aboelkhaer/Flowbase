import 'package:flowbase/exports.dart';

/// Replaces any visible snackbar with a branded toast for [type].
void showAppSnackBar(
  BuildContext context,
  String message, {
  SnackBarType type = SnackBarType.info,
  SnackBarAction? action,
}) {
  final bottomInset = MediaQuery.paddingOf(context).bottom;
  final messenger = ScaffoldMessenger.of(context);

  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        duration: Duration(milliseconds: type == SnackBarType.error ? 4200 : 3200),
        margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, bottomInset + 8.h),
        dismissDirection: DismissDirection.down,
        content: _AppToast(
          type: type,
          message: message,
          action: action,
          onDismiss: messenger.hideCurrentSnackBar,
        ),
      ),
    );
}

class _AppToast extends StatelessWidget {
  const _AppToast({
    required this.type,
    required this.message,
    required this.onDismiss,
    this.action,
  });

  final SnackBarType type;
  final String message;
  final SnackBarAction? action;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = switch (type) {
      SnackBarType.success => AppColors.success,
      SnackBarType.error => AppColors.error,
      SnackBarType.info => theme.colorScheme.primary,
    };
    final icon = switch (type) {
      SnackBarType.success => Icons.check_rounded,
      SnackBarType.error => Icons.close_rounded,
      SnackBarType.info => Icons.info_rounded,
    };
    final title = switch (type) {
      SnackBarType.success => AppStrings.snackbarSuccessTitle,
      SnackBarType.error => AppStrings.snackbarErrorTitle,
      SnackBarType.info => AppStrings.snackbarInfoTitle,
    };
    final surface = Color.lerp(
      theme.colorScheme.surface,
      accent,
      isDark ? 0.16 : 0.08,
    )!;
    final border = Color.lerp(
      AppDecorations.border(context),
      accent,
      isDark ? 0.45 : 0.32,
    )!;

    return Material(
      color: Colors.transparent,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: isDark ? 0.28 : 0.18),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18.r),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(color: border),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(surface, accent, isDark ? 0.14 : 0.1)!,
                  surface,
                ],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 4.w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          accent,
                          accent.withValues(alpha: 0.55),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: -18.r,
                  top: -22.r,
                  child: IgnorePointer(
                    child: Container(
                      width: 72.r,
                      height: 72.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: accent.withValues(alpha: isDark ? 0.14 : 0.08),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(14.w, 12.h, 10.w, 12.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 40.r,
                        height: 40.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: accent.withValues(alpha: isDark ? 0.22 : 0.14),
                          border: Border.all(
                            color: accent.withValues(alpha: 0.35),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: accent.withValues(alpha: 0.25),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(icon, color: accent, size: 22.r),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.2,
                                height: 1.15,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              message,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppDecorations.muted(context),
                                height: 1.35,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (action != null) ...[
                              SizedBox(height: 8.h),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton(
                                  onPressed: () {
                                    onDismiss();
                                    action!.onPressed();
                                  },
                                  style: TextButton.styleFrom(
                                    foregroundColor: accent,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 4.h,
                                    ),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  child: Text(
                                    action!.label,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: onDismiss,
                        tooltip: AppStrings.close,
                        visualDensity: VisualDensity.compact,
                        style: IconButton.styleFrom(
                          foregroundColor: AppDecorations.muted(context),
                          minimumSize: Size(32.r, 32.r),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        icon: Icon(Icons.close_rounded, size: 18.r),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
