import 'package:flowbase/exports.dart';

part 'user_profile_model_response.freezed.dart';
part 'user_profile_model_response.g.dart';

/// `/user-profile`. Blocks for modules outside the tenant's plan are null:
/// [wallet] needs `salaries`, [attendance] and [vacations] need `attendance`,
/// [errors] needs `errors`, [teamPerformance] needs `team_performance`.
@freezed
abstract class UserProfileModelResponse with _$UserProfileModelResponse {
  const factory UserProfileModelResponse({
    ProfilePersonalDataModel? personalData,
    ProfileWalletModel? wallet,
    ProfileAttendanceModel? attendance,
    ProfileVacationsModel? vacations,
    ProfileErrorsModel? errors,
    ProfilePercentageModel? percentage,
    ProfileTeamPerformanceModel? teamPerformance,
  }) = _UserProfileModelResponse;

  factory UserProfileModelResponse.fromJson(Map<String, dynamic> json) =>
      _$UserProfileModelResponseFromJson(unwrapData(json));
}

@freezed
abstract class ProfilePersonalDataModel with _$ProfilePersonalDataModel {
  const factory ProfilePersonalDataModel({
    @AsString() String? name,
    @AsString() String? sectionName,
    @AsString() String? site,
    @AsString() String? email,
    @AsString() String? birthdayDate,
    @AsString() String? joinDate,
    @AsString() String? address,
    @AsString() String? phone,
    @AsString() String? gender,
    @AsString() String? status,
    @AsString() String? profileImage,
  }) = _ProfilePersonalDataModel;

  factory ProfilePersonalDataModel.fromJson(Map<String, dynamic> json) =>
      _$ProfilePersonalDataModelFromJson(json);
}

@freezed
abstract class ProfileWalletModel with _$ProfileWalletModel {
  const factory ProfileWalletModel({
    @AsString() String? salary,
    @AsString() String? netSalary,
    @AsString() String? bonus,
    @AsString() String? deduction,
  }) = _ProfileWalletModel;

  factory ProfileWalletModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileWalletModelFromJson(json);
}

@freezed
abstract class ProfileAttendanceModel with _$ProfileAttendanceModel {
  const factory ProfileAttendanceModel({
    @AsString() String? totalDelay,
    @AsString() String? totalAttendTime,
  }) = _ProfileAttendanceModel;

  factory ProfileAttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileAttendanceModelFromJson(json);
}

@freezed
abstract class ProfileVacationsModel with _$ProfileVacationsModel {
  const factory ProfileVacationsModel({
    @AsString() String? vacationCount,
    @AsString() String? permissionCount,
    @AsString() String? pendingCount,
  }) = _ProfileVacationsModel;

  factory ProfileVacationsModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileVacationsModelFromJson(json);
}

@freezed
abstract class ProfileErrorsModel with _$ProfileErrorsModel {
  const factory ProfileErrorsModel({@AsString() String? errorCount}) =
      _ProfileErrorsModel;

  factory ProfileErrorsModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileErrorsModelFromJson(json);
}

@freezed
abstract class ProfilePercentageModel with _$ProfilePercentageModel {
  const factory ProfilePercentageModel({
    @AsString() String? finalPercentage,
    @AsString() String? finalGrade,
    @AsString() String? mangerEvaluation,
    @AsString() String? errors,
    @AsString() String? attend,
    @AsString() String? productivity,
  }) = _ProfilePercentageModel;

  factory ProfilePercentageModel.fromJson(Map<String, dynamic> json) =>
      _$ProfilePercentageModelFromJson(json);
}

@freezed
abstract class ProfileTeamPerformanceModel with _$ProfileTeamPerformanceModel {
  const factory ProfileTeamPerformanceModel({
    @AsString() String? myPoints,
    @AsString() String? mySectionRank,
    @AsString() String? sectionTotalRanked,
  }) = _ProfileTeamPerformanceModel;

  factory ProfileTeamPerformanceModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileTeamPerformanceModelFromJson(json);
}
