import 'package:flowbase/exports.dart';

/// Asks why a clock-in is late. Resolves to the reason, or null when closed.
class DelayReasonSheet extends StatefulWidget {
  const DelayReasonSheet({super.key, this.delayMinutes});

  final String? delayMinutes;

  static Future<String?> show(BuildContext context, {String? delayMinutes}) {
    return showAppBottomSheet<String>(
      context,
      title: AppStrings.lateClockIn,
      child: DelayReasonSheet(delayMinutes: delayMinutes),
    );
  }

  @override
  State<DelayReasonSheet> createState() => _DelayReasonSheetState();
}

class _DelayReasonSheetState extends State<DelayReasonSheet> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(_reasonController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final minutes = widget.delayMinutes;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            minutes == null
                ? AppStrings.lateReasonPrompt
                : AppStrings.lateByMinutes(minutes),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _reasonController,
            label: AppStrings.delayReason,
            hint: AppStrings.delayReasonHint,
            minLines: 2,
            maxLines: 4,
            maxLength: 255,
            keyboardType: TextInputType.multiline,
            validator: AppValidators.required(AppStrings.reasonRequired),
          ),
          SizedBox(height: 16.h),
          CustomElevatedButton(
            text: AppStrings.confirmClockIn,
            icon: Icons.login_rounded,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
