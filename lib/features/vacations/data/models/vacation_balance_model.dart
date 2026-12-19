import 'package:flowbase/exports.dart';

part 'vacation_balance_model.freezed.dart';
part 'vacation_balance_model.g.dart';

Object? _objectOrNull(Map<dynamic, dynamic> json, String key) =>
    json[key] is Map ? json[key] : null;

Object? _readPermissionHours(Map<dynamic, dynamic> json, String key) {
  for (final candidate in const [
    'permission',
    'permissions',
    'permission_hours',
  ]) {
    if (json[candidate] case final Map<dynamic, dynamic> value) return value;
  }
  return null;
}

/// `/vacation-balance?year=`: leave balances plus this month's permission
/// hours.
@freezed
abstract class VacationBalanceModel with _$VacationBalanceModel {
  const factory VacationBalanceModel({
    @AsInt() int? year,
    @AsString() String? annualTotal,
    @AsString() String? annualUsed,
    @AsString() String? annualRemaining,
    @JsonKey(readValue: _objectOrNull) LeaveBucketModel? emergency,
    @JsonKey(readValue: _objectOrNull) LeaveBucketModel? sick,
    @JsonKey(readValue: _objectOrNull) LeaveBucketModel? regular,
    @JsonKey(readValue: _readPermissionHours) PermissionHoursModel? permission,
  }) = _VacationBalanceModel;

  factory VacationBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$VacationBalanceModelFromJson(unwrapData(json));
}

@freezed
abstract class LeaveBucketModel with _$LeaveBucketModel {
  const factory LeaveBucketModel({
    @AsString() String? total,
    @AsString() String? used,
    @AsString() String? remaining,
  }) = _LeaveBucketModel;

  factory LeaveBucketModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveBucketModelFromJson(json);
}

@freezed
abstract class PermissionHoursModel with _$PermissionHoursModel {
  const factory PermissionHoursModel({
    @AsString() String? used,
    @AsString() String? remaining,
    @AsString() String? monthlyLimit,
  }) = _PermissionHoursModel;

  factory PermissionHoursModel.fromJson(Map<String, dynamic> json) =>
      _$PermissionHoursModelFromJson(json);
}
