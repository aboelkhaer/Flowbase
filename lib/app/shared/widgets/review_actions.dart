import 'package:flowbase/exports.dart';

/// Reject / Accept buttons for a manager decision.
class ReviewActions extends StatelessWidget {
  const ReviewActions({
    super.key,
    required this.onAccept,
    required this.onReject,
  });

  final VoidCallback onAccept;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextButton(
          onPressed: onReject,
          style: TextButton.styleFrom(foregroundColor: AppColors.error),
          child: const Text(AppStrings.reject),
        ),
        SizedBox(width: 8.w),
        FilledButton(
          onPressed: onAccept,
          style: FilledButton.styleFrom(backgroundColor: AppColors.success),
          child: const Text(AppStrings.accept),
        ),
      ],
    );
  }
}
