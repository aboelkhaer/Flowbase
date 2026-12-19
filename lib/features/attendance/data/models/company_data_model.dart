import 'package:flowbase/exports.dart';

part 'company_data_model.freezed.dart';
part 'company_data_model.g.dart';

/// `/company-data`: the workplace location and today's punches.
@freezed
abstract class CompanyDataModel with _$CompanyDataModel {
  const factory CompanyDataModel({
    @AsDouble() double? companyLatitude,
    @AsDouble() double? companyLongitude,

    /// Allowed distance from the company, in meters.
    @AsDouble() double? allowedSpace,
    @AsString() String? attendTime,
    @AsString() String? leaveTime,
    @AsString() String? timeWorked,
    @AsString() String? sinceClockIn,
    @AsString() String? breakIn,
    @AsString() String? breakOut,
    @AsString() String? breakRound,
    @AsString() String? overTimeIn,
    @AsString() String? overTimeOut,
    @AsString() String? overTimeRound,

    /// True once today's working hours are complete, which opens overtime.
    @AsBool() bool? overtimeStatus,
  }) = _CompanyDataModel;

  const CompanyDataModel._();

  factory CompanyDataModel.fromJson(Map<String, dynamic> json) =>
      _$CompanyDataModelFromJson(unwrapData(json));

  bool get hasClockedIn => attendTime != null;

  bool get hasClockedOut => leaveTime != null;

  bool get isOnShift => hasClockedIn && !hasClockedOut;

  bool get isOnBreak => isOnShift && breakIn != null && breakOut == null;

  bool get isOnOvertime => overTimeIn != null && overTimeOut == null;

  bool get canStartOvertime =>
      hasClockedOut && !isOnOvertime && (overtimeStatus ?? false);
}
