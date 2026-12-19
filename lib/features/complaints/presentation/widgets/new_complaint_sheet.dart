import 'package:flowbase/exports.dart';

/// Complaint, suggestion or meeting request. Resolves to true once sent.
class NewComplaintSheet extends StatefulWidget {
  const NewComplaintSheet({super.key});

  static Future<bool?> show(BuildContext context) {
    return showAppBottomSheet<bool>(
      context,
      title: AppStrings.newComplaint,
      child: BlocProvider(
        create: (_) => sl<SendComplaintCubit>(),
        child: const NewComplaintSheet(),
      ),
    );
  }

  @override
  State<NewComplaintSheet> createState() => _NewComplaintSheetState();
}

class _NewComplaintSheetState extends State<NewComplaintSheet> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();
  ComplaintType _type = ComplaintType.complaint;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<SendComplaintCubit>().submit(
      type: _type,
      note: _noteController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SendComplaintCubit, ActionState>(
      listener: (context, state) {
        switch (state) {
          case ActionSucceeded(:final message):
            Navigator.of(context).pop(true);
            showAppSnackBar(context, message, type: SnackBarType.success);
          case ActionFailed(:final message):
            showAppSnackBar(context, message, type: SnackBarType.error);
          default:
            break;
        }
      },
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<ComplaintType>(
              segments: [
                for (final type in ComplaintType.values)
                  ButtonSegment(
                    value: type,
                    label: Text(type.label),
                    icon: Icon(type.icon),
                  ),
              ],
              selected: {_type},
              showSelectedIcon: false,
              onSelectionChanged: (selection) =>
                  setState(() => _type = selection.first),
            ),
            SizedBox(height: 16.h),
            CustomTextFormField(
              controller: _noteController,
              label: AppStrings.note,
              hint: AppStrings.complaintNoteHint,
              minLines: 3,
              maxLines: 6,
              maxLength: 1000,
              keyboardType: TextInputType.multiline,
              validator: AppValidators.required(AppStrings.noteRequired),
            ),
            SizedBox(height: 16.h),
            BlocSelector<SendComplaintCubit, ActionState, bool>(
              selector: (state) => state is ActionInProgress,
              builder: (context, isLoading) => CustomElevatedButton(
                text: AppStrings.send,
                icon: Icons.send_rounded,
                isLoading: isLoading,
                onPressed: _submit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
