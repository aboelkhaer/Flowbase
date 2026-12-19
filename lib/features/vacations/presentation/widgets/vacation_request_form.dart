import 'package:flowbase/exports.dart';

class VacationRequestForm extends StatefulWidget {
  const VacationRequestForm({super.key, required this.types});

  final List<VacationTypeModel> types;

  @override
  State<VacationRequestForm> createState() => _VacationRequestFormState();
}

class _VacationRequestFormState extends State<VacationRequestForm> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();
  late VacationTypeModel _type = widget.types.first;
  DateTime _startDate = DateUtils.dateOnly(DateTime.now());
  DateTime? _endDate;
  TimeOfDay? _fromTime;
  TimeOfDay? _toTime;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<DateTime?> _pickDate(DateTime initial, {DateTime? first}) {
    final today = DateUtils.dateOnly(DateTime.now());
    return showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first ?? DateTime(today.year - 1),
      lastDate: DateTime(today.year + 1, 12, 31),
    );
  }

  Future<void> _pickStartDate() async {
    final picked = await _pickDate(_startDate);
    if (picked == null) return;
    setState(() {
      _startDate = picked;
      if (_endDate case final end? when end.isBefore(picked)) _endDate = null;
    });
  }

  Future<void> _pickEndDate() async {
    final picked = await _pickDate(_endDate ?? _startDate, first: _startDate);
    if (picked != null) setState(() => _endDate = picked);
  }

  Future<void> _pickTime({required bool isFrom}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime:
          (isFrom ? _fromTime : _toTime) ??
          (isFrom
              ? const TimeOfDay(hour: 9, minute: 0)
              : const TimeOfDay(hour: 11, minute: 0)),
    );
    if (picked == null) return;
    setState(() => isFrom ? _fromTime = picked : _toTime = picked);
  }

  VacationRequestParams get _params => VacationRequestParams(
    type: _type,
    startDate: _startDate,
    endDate: _endDate,
    fromTime: _fromTime,
    toTime: _toTime,
    note: _noteController.text,
  );

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final params = _params;
    final error = params.validate();
    if (error != null) {
      showAppSnackBar(context, error, type: SnackBarType.error);
      return;
    }
    FocusScope.of(context).unfocus();
    context.read<VacationRequestCubit>().submit(params);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final limit = _type.monthlyHoursLimit;
    final endDate = _endDate;
    return Form(
      key: _formKey,
      child: ListView(
        padding: EdgeInsets.all(16.r),
        children: [
          Text(AppStrings.requestType, style: theme.textTheme.labelLarge),
          SizedBox(height: 8.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              for (final type in widget.types)
                ChoiceChip(
                  label: Text(type.displayName),
                  selected: type == _type,
                  onSelected: (_) => setState(() => _type = type),
                ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            _type.isHourly && limit != null
                ? AppStrings.monthlyPermissionLimit(limit)
                : (_type.deductsBalance ?? false)
                ? AppStrings.deductsBalance
                : AppStrings.noDeduction,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 16.h),
          _PickerTile(
            icon: Icons.event_outlined,
            label: _type.isHourly ? AppStrings.date : AppStrings.startDate,
            value: AppFormatters.displayDate(_startDate),
            onTap: _pickStartDate,
          ),
          if (_type.isHourly) ...[
            Row(
              children: [
                Expanded(
                  child: _PickerTile(
                    icon: Icons.schedule_rounded,
                    label: AppStrings.fromTime,
                    value: _fromTime?.format(context),
                    onTap: () => _pickTime(isFrom: true),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: _PickerTile(
                    icon: Icons.schedule_rounded,
                    label: AppStrings.toTime,
                    value: _toTime?.format(context),
                    onTap: () => _pickTime(isFrom: false),
                  ),
                ),
              ],
            ),
          ] else
            _PickerTile(
              icon: Icons.event_available_outlined,
              label: AppStrings.endDate,
              value: endDate == null ? null : AppFormatters.displayDate(endDate),
              onTap: _pickEndDate,
              onClear: endDate == null
                  ? null
                  : () => setState(() => _endDate = null),
            ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _noteController,
            label: AppStrings.note,
            hint: AppStrings.requestNoteHint,
            minLines: 3,
            maxLines: 5,
            maxLength: VacationRequestParams.maxNoteLength,
            keyboardType: TextInputType.multiline,
            validator: AppValidators.text(
              requiredMessage: AppStrings.noteRequired,
              max: VacationRequestParams.maxNoteLength,
            ),
          ),
          SizedBox(height: 24.h),
          BlocSelector<VacationRequestCubit, ActionState, bool>(
            selector: (state) => state is ActionInProgress,
            builder: (context, isLoading) => CustomElevatedButton(
              text: AppStrings.submit,
              icon: Icons.send_rounded,
              isLoading: isLoading,
              onPressed: _submit,
            ),
          ),
        ],
      ),
    );
  }
}

class _PickerTile extends StatelessWidget {
  const _PickerTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.onClear,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.only(bottom: 8.h),
      child: ListTile(
        leading: Icon(icon),
        title: Text(label, style: theme.textTheme.bodySmall),
        subtitle: Text(
          value ?? AppStrings.notAvailable,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: onClear == null
            ? null
            : IconButton(
                tooltip: AppStrings.cancel,
                icon: const Icon(Icons.close_rounded),
                onPressed: onClear,
              ),
        onTap: onTap,
      ),
    );
  }
}
