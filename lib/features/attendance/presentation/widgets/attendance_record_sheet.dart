import 'package:flowbase/exports.dart';

/// A record's details plus the punch correction request
/// (`POST /attend_disagree/{id}`). Corrections are approved on the dashboard.
class AttendanceRecordSheet extends StatefulWidget {
  const AttendanceRecordSheet({super.key, required this.record});

  final AttendanceRecordModel record;

  static Future<void> show(
    BuildContext context, {
    required AttendanceRecordModel record,
  }) {
    return showAppBottomSheet<void>(
      context,
      title: AppFormatters.date(record.date),
      child: BlocProvider(
        create: (_) => sl<ReportAttendanceProblemCubit>(),
        child: AttendanceRecordSheet(record: record),
      ),
    );
  }

  @override
  State<AttendanceRecordSheet> createState() => _AttendanceRecordSheetState();
}

class _AttendanceRecordSheetState extends State<AttendanceRecordSheet> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _submit() {
    final id = widget.record.id;
    if (id == null || !(_formKey.currentState?.validate() ?? false)) return;
    context.read<ReportAttendanceProblemCubit>().submit(
      recordId: id,
      note: _noteController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final record = widget.record;
    return BlocListener<ReportAttendanceProblemCubit, ActionState>(
      listener: (context, state) {
        switch (state) {
          case ActionSucceeded(:final message):
            Navigator.of(context).pop();
            showAppSnackBar(context, message, type: SnackBarType.success);
          case ActionFailed(:final message):
            showAppSnackBar(context, message, type: SnackBarType.error);
          default:
            break;
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InfoRow(label: AppStrings.attendedAt, value: record.attend),
          InfoRow(label: AppStrings.leftAt, value: record.leave),
          InfoRow(label: AppStrings.timeWorked, value: record.timeAtWork),
          InfoRow(label: AppStrings.delay, value: record.delay),
          InfoRow(label: AppStrings.points, value: record.points),
          if (record.totalOvertimeHours != null)
            InfoRow(
              label: AppStrings.overtimeHours,
              value: record.totalOvertimeHours,
            ),
          if (record.askedNote != null)
            InfoRow(label: AppStrings.lateNote, value: record.askedNote),
          if (record.id != null) ...[
            SizedBox(height: 16.h),
            Form(
              key: _formKey,
              child: CustomTextFormField(
                controller: _noteController,
                label: AppStrings.reportProblem,
                hint: AppStrings.reportProblemHint,
                minLines: 2,
                maxLines: 4,
                maxLength: 255,
                keyboardType: TextInputType.multiline,
                validator: AppValidators.required(AppStrings.noteRequired),
              ),
            ),
            SizedBox(height: 12.h),
            BlocSelector<ReportAttendanceProblemCubit, ActionState, bool>(
              selector: (state) => state is ActionInProgress,
              builder: (context, isLoading) => CustomElevatedButton(
                text: AppStrings.reportProblem,
                icon: Icons.flag_outlined,
                isLoading: isLoading,
                onPressed: _submit,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
