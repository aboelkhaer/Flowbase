import 'package:flowbase/exports.dart';

/// A leave or permission request. [actions] replaces the default delete
/// control (used on the approvals screen).
class VacationRequestTile extends StatelessWidget {
  const VacationRequestTile({
    super.key,
    required this.request,
    this.showRequester = false,
    this.isBusy = false,
    this.onDelete,
    this.actions,
  });

  final VacationRequestModel request;
  final bool showRequester;
  final bool isBusy;
  final VoidCallback? onDelete;
  final Widget? actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final status = request.requestStatus;
    final accent = status.color;
    final timeRange =
        request.requests ??
        [request.fromTime, request.toTime].whereType<String>().join(' – ');
    final typeLabel = showRequester
        ? (request.userName ?? AppStrings.notAvailable)
        : _typeLabel(request.type);
    final (icon, iconColor) = _typeVisual(request, theme);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        color: theme.colorScheme.surface,
        border: Border.all(
          color: Color.lerp(
            AppDecorations.border(context),
            accent,
            isDark ? 0.28 : 0.16,
          )!,
        ),
        boxShadow: AppDecorations.cardShadow(context),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18.r),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 4.w,
                color: accent,
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 40.r,
                            height: 40.r,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: iconColor.withValues(
                                alpha: isDark ? 0.2 : 0.12,
                              ),
                            ),
                            child: Icon(icon, color: iconColor, size: 20.r),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  typeLabel,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                                if (showRequester) ...[
                                  SizedBox(height: 2.h),
                                  Text(
                                    [
                                      _typeLabel(request.type),
                                      request.section,
                                    ].whereType<String>().join(' · '),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: AppDecorations.muted(context),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          StatusChip.request(status),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      _MetaRow(
                        icon: Icons.event_rounded,
                        text: request.period,
                      ),
                      if (request.isPermission && timeRange.isNotEmpty) ...[
                        SizedBox(height: 6.h),
                        _MetaRow(
                          icon: Icons.schedule_rounded,
                          text: request.hours == null
                              ? timeRange
                              : '$timeRange · ${request.hours} ${AppStrings.hours}',
                        ),
                      ] else if (request.daysCount != null) ...[
                        SizedBox(height: 6.h),
                        _MetaRow(
                          icon: Icons.timelapse_rounded,
                          text: '${request.daysCount} ${AppStrings.days}',
                        ),
                      ],
                      if (request.displayNote case final note?) ...[
                        SizedBox(height: 8.h),
                        Text(
                          note,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppDecorations.muted(context),
                            height: 1.35,
                          ),
                        ),
                      ],
                      if (request.adminNote case final reply?) ...[
                        SizedBox(height: 8.h),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(10.r),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: theme.colorScheme.primary.withValues(
                              alpha: isDark ? 0.12 : 0.06,
                            ),
                          ),
                          child: Text(
                            '${AppStrings.managerReply}: $reply',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                      if (onDelete != null || actions != null) ...[
                        SizedBox(height: 10.h),
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: isBusy
                              ? SizedBox.square(
                                  dimension: 22.r,
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : actions ??
                                    TextButton.icon(
                                      onPressed: onDelete,
                                      style: TextButton.styleFrom(
                                        foregroundColor:
                                            theme.colorScheme.error,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      icon: Icon(
                                        Icons.delete_outline_rounded,
                                        size: 18.r,
                                      ),
                                      label: const Text(AppStrings.delete),
                                    ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static (IconData, Color) _typeVisual(
    VacationRequestModel request,
    ThemeData theme,
  ) {
    if (request.isPermission) {
      return (Icons.schedule_rounded, theme.colorScheme.primary);
    }
    return switch (request.type?.toLowerCase()) {
      'sick' => (Icons.local_hospital_outlined, AppColors.warning),
      'emergency' => (Icons.priority_high_rounded, AppColors.error),
      'home' => (Icons.home_outlined, AppColors.primaryLight),
      _ => (Icons.beach_access_rounded, AppColors.success),
    };
  }

  static String _typeLabel(String? type) => switch (type) {
    null => AppStrings.notAvailable,
    VacationTypeModel.permissionValue => AppStrings.permissionRequest,
    VacationTypeModel.homeValue => AppStrings.leaveWorkFromHome,
    _ => AppStrings.namedLeave(type),
  };
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15.r, color: AppDecorations.muted(context)),
        SizedBox(width: 6.w),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
