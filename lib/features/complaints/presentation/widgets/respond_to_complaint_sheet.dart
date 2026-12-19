import 'package:flowbase/exports.dart';

/// Accept or reject with a reply and a time (the meeting time for meeting
/// requests). Resolves to true once sent.
class RespondToComplaintSheet extends StatefulWidget {
  const RespondToComplaintSheet({super.key, required this.complaint});

  final ComplaintModel complaint;

  static Future<bool?> show(
    BuildContext context, {
    required ComplaintModel complaint,
  }) {
    return showAppBottomSheet<bool>(
      context,
      title: AppStrings.respond,
      child: BlocProvider(
        create: (_) => sl<RespondToComplaintCubit>(),
        child: RespondToComplaintSheet(complaint: complaint),
      ),
    );
  }

  @override
  State<RespondToComplaintSheet> createState() =>
      _RespondToComplaintSheetState();
}

class _RespondToComplaintSheetState extends State<RespondToComplaintSheet> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();
  bool _accept = true;
  DateTime _time = DateTime.now();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _time,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_time),
    );
    if (time == null) return;
    setState(
      () => _time = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      ),
    );
  }

  void _submit() {
    final id = widget.complaint.id;
    if (id == null || !(_formKey.currentState?.validate() ?? false)) return;
    context.read<RespondToComplaintCubit>().submit(
      RespondToComplaintParams(
        id: id,
        accept: _accept,
        note: _noteController.text,
        time: _time,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMeeting =
        widget.complaint.complaintType == ComplaintType.meetManager;
    return BlocListener<RespondToComplaintCubit, ActionState>(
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
            if (widget.complaint.userNote case final note?) ...[
              Text(note, style: theme.textTheme.bodyMedium),
              SizedBox(height: 16.h),
            ],
            Text(AppStrings.decision, style: theme.textTheme.labelLarge),
            SizedBox(height: 8.h),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: true,
                  label: Text(AppStrings.accept),
                  icon: Icon(Icons.check_rounded),
                ),
                ButtonSegment(
                  value: false,
                  label: Text(AppStrings.reject),
                  icon: Icon(Icons.close_rounded),
                ),
              ],
              selected: {_accept},
              onSelectionChanged: (selection) =>
                  setState(() => _accept = selection.first),
            ),
            SizedBox(height: 16.h),
            CustomTextFormField(
              controller: _noteController,
              label: AppStrings.replyNote,
              hint: AppStrings.replyNoteHint,
              minLines: 2,
              maxLines: 5,
              keyboardType: TextInputType.multiline,
              validator: AppValidators.required(AppStrings.noteRequired),
            ),
            SizedBox(height: 8.h),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event_outlined),
              title: Text(isMeeting ? AppStrings.meetingTime : AppStrings.date),
              subtitle: Text(
                AppFormatters.dateTime(AppFormatters.apiDateTime(_time)),
              ),
              trailing: const Icon(Icons.edit_calendar_outlined),
              onTap: _pickTime,
            ),
            SizedBox(height: 16.h),
            BlocSelector<RespondToComplaintCubit, ActionState, bool>(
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
