import 'package:flowbase/exports.dart';

part 'home_model_response.freezed.dart';
part 'home_model_response.g.dart';

/// `GET /api/mobile/home` — personal (and optional management) dashboard.
@freezed
abstract class HomeModelResponse with _$HomeModelResponse {
  const factory HomeModelResponse({HomeDataModel? data}) = _HomeModelResponse;

  factory HomeModelResponse.fromJson(Map<String, dynamic> json) =>
      _$HomeModelResponseFromJson(json);
}

@freezed
abstract class HomeDataModel with _$HomeDataModel {
  const factory HomeDataModel({
    HomePersonalModel? personal,
    /// Present when the employee manages people; null for agents.
    Map<String, dynamic>? management,

    /// Optional; preferred source is login/bootstrap/permissions.
    @JsonKey(fromJson: optionalStringListFromJson) List<String>? features,
  }) = _HomeDataModel;

  const HomeDataModel._();

  factory HomeDataModel.fromJson(Map<String, dynamic> json) =>
      _$HomeDataModelFromJson(json);

  int? get unreadNotifications => personal?.notifications?.unreadCount;
}

@freezed
abstract class HomePersonalModel with _$HomePersonalModel {
  const factory HomePersonalModel({
    HomeUserBriefModel? user,
    HomeAttendanceSnapshotModel? attendance,
    HomeLeaveSnapshotModel? leave,
    HomePayrollSnapshotModel? payroll,
    HomeSalesTargetsSnapshotModel? salesTargets,
    HomeNotificationsSnapshotModel? notifications,
  }) = _HomePersonalModel;

  factory HomePersonalModel.fromJson(Map<String, dynamic> json) =>
      _$HomePersonalModelFromJson(json);
}

@freezed
abstract class HomeUserBriefModel with _$HomeUserBriefModel {
  const factory HomeUserBriefModel({
    @AsInt() int? id,
    @AsString() String? name,
    @AsString() String? jobTitle,
    HomeNamedRefModel? section,
  }) = _HomeUserBriefModel;

  factory HomeUserBriefModel.fromJson(Map<String, dynamic> json) =>
      _$HomeUserBriefModelFromJson(json);
}

@freezed
abstract class HomeNamedRefModel with _$HomeNamedRefModel {
  const factory HomeNamedRefModel({
    @AsInt() int? id,
    @AsString() String? name,
  }) = _HomeNamedRefModel;

  factory HomeNamedRefModel.fromJson(Map<String, dynamic> json) =>
      _$HomeNamedRefModelFromJson(json);
}

@freezed
abstract class HomeAttendanceSnapshotModel with _$HomeAttendanceSnapshotModel {
  const factory HomeAttendanceSnapshotModel({
    @AsString() String? workDate,
    @AsString() String? status,
    HomeShiftModel? shift,
    @AsString() String? checkedInAt,
    @AsString() String? checkedOutAt,
    @AsInt() int? lateMinutes,
    @AsInt() int? earlyMinutes,
  }) = _HomeAttendanceSnapshotModel;

  factory HomeAttendanceSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$HomeAttendanceSnapshotModelFromJson(json);
}

@freezed
abstract class HomeShiftModel with _$HomeShiftModel {
  const factory HomeShiftModel({
    @AsString() String? name,
    @AsString() String? startsAt,
    @AsString() String? endsAt,
  }) = _HomeShiftModel;

  factory HomeShiftModel.fromJson(Map<String, dynamic> json) =>
      _$HomeShiftModelFromJson(json);
}

@freezed
abstract class HomeLeaveSnapshotModel with _$HomeLeaveSnapshotModel {
  const factory HomeLeaveSnapshotModel({
    HomeLeaveBalancesModel? balances,
    @AsInt() int? permissionHoursRemaining,
    @AsInt() int? pendingCount,
  }) = _HomeLeaveSnapshotModel;

  factory HomeLeaveSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$HomeLeaveSnapshotModelFromJson(json);
}

@freezed
abstract class HomeLeaveBalancesModel with _$HomeLeaveBalancesModel {
  const factory HomeLeaveBalancesModel({
    @AsInt() int? regular,
    @AsInt() int? sick,
    @AsInt() int? emergency,
  }) = _HomeLeaveBalancesModel;

  factory HomeLeaveBalancesModel.fromJson(Map<String, dynamic> json) =>
      _$HomeLeaveBalancesModelFromJson(json);
}

@freezed
abstract class HomePayrollSnapshotModel with _$HomePayrollSnapshotModel {
  const factory HomePayrollSnapshotModel({
    @AsString() String? month,
    @AsString() String? netSalary,
    @AsBool() bool? hasSalary,
    @AsBool() bool? snapshotMissing,
  }) = _HomePayrollSnapshotModel;

  factory HomePayrollSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$HomePayrollSnapshotModelFromJson(json);
}

@freezed
abstract class HomeSalesTargetsSnapshotModel
    with _$HomeSalesTargetsSnapshotModel {
  const factory HomeSalesTargetsSnapshotModel({
    @AsInt() int? assigned,
    @AsInt() int? current,
    @AsInt() int? notLinked,
    @AsInt() int? met,
  }) = _HomeSalesTargetsSnapshotModel;

  factory HomeSalesTargetsSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$HomeSalesTargetsSnapshotModelFromJson(json);
}

@freezed
abstract class HomeNotificationsSnapshotModel
    with _$HomeNotificationsSnapshotModel {
  const factory HomeNotificationsSnapshotModel({
    @AsInt() int? unreadCount,
  }) = _HomeNotificationsSnapshotModel;

  factory HomeNotificationsSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$HomeNotificationsSnapshotModelFromJson(json);
}
