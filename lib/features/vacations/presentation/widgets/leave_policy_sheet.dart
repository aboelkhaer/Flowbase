import 'package:flowbase/exports.dart';

/// Shows the leave policy. Resolves to true when the employee agrees.
class LeavePolicySheet extends StatelessWidget {
  const LeavePolicySheet({super.key, this.policy});

  final VacationPolicyModel? policy;

  static Future<bool?> show(
    BuildContext context, {
    VacationPolicyModel? policy,
  }) {
    return showAppBottomSheet<bool>(
      context,
      title: policy?.title ?? AppStrings.leavePolicy,
      child: LeavePolicySheet(policy: policy),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          policy?.content ?? AppStrings.probationNote,
          style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
        ),
        SizedBox(height: 24.h),
        CustomElevatedButton(
          text: AppStrings.acknowledgePolicy,
          icon: Icons.check_rounded,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    );
  }
}
