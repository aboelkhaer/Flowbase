import 'package:flowbase/exports.dart';

part 'vacations_model_response.freezed.dart';
part 'vacations_model_response.g.dart';

/// `/vacations`: the employee's requests, the request types for the form and
/// the leave policy the employee must accept before sending a request.
@freezed
abstract class VacationsModelResponse with _$VacationsModelResponse {
  const factory VacationsModelResponse({
    @AsBool() bool? hasRead,
    @AsBool() bool? mustAcknowledge,
    @AsString() String? message,
    VacationPolicyModel? instructions,
    @Default(<VacationTypeModel>[]) List<VacationTypeModel> types,
    @Default(<VacationRequestModel>[]) List<VacationRequestModel> data,
  }) = _VacationsModelResponse;

  const VacationsModelResponse._();

  factory VacationsModelResponse.fromJson(Map<String, dynamic> json) =>
      _$VacationsModelResponseFromJson(json);

  bool get needsPolicyAcknowledgement =>
      (mustAcknowledge ?? false) || (instructions != null && hasRead != true);

  /// The types from the backend, or the documented ones when it sends none.
  List<VacationTypeModel> get requestTypes =>
      types.isEmpty ? VacationTypeModel.documented : types;
}

@freezed
abstract class VacationPolicyModel with _$VacationPolicyModel {
  const factory VacationPolicyModel({
    @AsString() String? version,
    @AsString() String? title,
    @AsString() String? content,
  }) = _VacationPolicyModel;

  factory VacationPolicyModel.fromJson(Map<String, dynamic> json) =>
      _$VacationPolicyModelFromJson(json);
}

@freezed
abstract class VacationTypeModel with _$VacationTypeModel {
  const factory VacationTypeModel({
    /// Sent as `type`: Permission, Home, Emergency, Sick or Regular.
    @AsString() String? value,
    @AsString() String? label,
    @AsString() String? form,
    @JsonKey(fromJson: stringListFromJson)
    @Default(<String>[])
    List<String> fields,
    @AsBool() bool? deductsBalance,

    /// `hours` for permissions, otherwise days.
    @AsString() String? unit,
    @AsString() String? monthlyHoursLimit,
  }) = _VacationTypeModel;

  const VacationTypeModel._();

  factory VacationTypeModel.fromJson(Map<String, dynamic> json) =>
      _$VacationTypeModelFromJson(json);

  static const String permissionValue = 'Permission';
  static const String homeValue = 'Home';

  /// The request types listed in the backend guide.
  static const List<VacationTypeModel> documented = [
    VacationTypeModel(
      value: permissionValue,
      label: AppStrings.leaveHourlyPermission,
      fields: ['from_time', 'to_time'],
      deductsBalance: false,
      unit: 'hours',
      monthlyHoursLimit: '8',
    ),
    VacationTypeModel(
      value: homeValue,
      label: AppStrings.leaveWorkFromHome,
      deductsBalance: false,
    ),
    VacationTypeModel(
      value: 'Emergency',
      label: AppStrings.leaveEmergency,
      deductsBalance: true,
    ),
    VacationTypeModel(
      value: 'Sick',
      label: AppStrings.leaveSick,
      deductsBalance: true,
    ),
    VacationTypeModel(
      value: 'Regular',
      label: AppStrings.leaveRegular,
      deductsBalance: true,
    ),
  ];

  /// Hour-to-hour permission with `from_time` and `to_time`.
  bool get isHourly =>
      value == permissionValue ||
      this.unit == 'hours' ||
      fields.contains('from_time');

  String get displayName => label ?? value ?? '';
}

/// A leave or permission request, as listed for the employee and for
/// managers.
@freezed
abstract class VacationRequestModel with _$VacationRequestModel {
  const factory VacationRequestModel({
    @AsInt() int? id,
    @AsString() String? userName,
    @AsString() String? section,
    @AsString() String? role,
    @AsString() String? type,
    @AsString() String? startDate,
    @AsString() String? endDate,
    @AsString() String? daysCount,
    @AsString() String? hours,
    @AsString() String? fromTime,
    @AsString() String? toTime,

    /// "09:00 - 11:30" for permissions.
    @AsString() String? requests,
    @AsString() String? note,
    @AsString() String? userNote,
    @AsString() String? adminNote,
    @AsString() String? managerTime,
    @AsString() String? status,
    @AsString() String? vacationCounts,
    @AsString() String? createdAt,
  }) = _VacationRequestModel;

  const VacationRequestModel._();

  factory VacationRequestModel.fromJson(Map<String, dynamic> json) =>
      _$VacationRequestModelFromJson(json);

  RequestStatus get requestStatus => RequestStatus.fromApi(status);

  bool get isPermission => type == VacationTypeModel.permissionValue;

  String? get displayNote => note ?? userNote;

  /// "28 Oct 2026" or "28 Oct 2026 – 29 Oct 2026".
  String get period {
    final start = AppFormatters.date(startDate);
    if (endDate == null || endDate == startDate) return start;
    return '$start – ${AppFormatters.date(endDate)}';
  }
}
