// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vacation_balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VacationBalanceModel _$VacationBalanceModelFromJson(
  Map<String, dynamic> json,
) => _VacationBalanceModel(
  year: const AsInt().fromJson(json['year']),
  annualTotal: const AsString().fromJson(json['annual_total']),
  annualUsed: const AsString().fromJson(json['annual_used']),
  annualRemaining: const AsString().fromJson(json['annual_remaining']),
  emergency: _objectOrNull(json, 'emergency') == null
      ? null
      : LeaveBucketModel.fromJson(
          _objectOrNull(json, 'emergency') as Map<String, dynamic>,
        ),
  sick: _objectOrNull(json, 'sick') == null
      ? null
      : LeaveBucketModel.fromJson(
          _objectOrNull(json, 'sick') as Map<String, dynamic>,
        ),
  regular: _objectOrNull(json, 'regular') == null
      ? null
      : LeaveBucketModel.fromJson(
          _objectOrNull(json, 'regular') as Map<String, dynamic>,
        ),
  permission: _readPermissionHours(json, 'permission') == null
      ? null
      : PermissionHoursModel.fromJson(
          _readPermissionHours(json, 'permission') as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$VacationBalanceModelToJson(
  _VacationBalanceModel instance,
) => <String, dynamic>{
  'year': ?const AsInt().toJson(instance.year),
  'annual_total': ?const AsString().toJson(instance.annualTotal),
  'annual_used': ?const AsString().toJson(instance.annualUsed),
  'annual_remaining': ?const AsString().toJson(instance.annualRemaining),
  'emergency': ?instance.emergency?.toJson(),
  'sick': ?instance.sick?.toJson(),
  'regular': ?instance.regular?.toJson(),
  'permission': ?instance.permission?.toJson(),
};

_LeaveBucketModel _$LeaveBucketModelFromJson(Map<String, dynamic> json) =>
    _LeaveBucketModel(
      total: const AsString().fromJson(json['total']),
      used: const AsString().fromJson(json['used']),
      remaining: const AsString().fromJson(json['remaining']),
    );

Map<String, dynamic> _$LeaveBucketModelToJson(_LeaveBucketModel instance) =>
    <String, dynamic>{
      'total': ?const AsString().toJson(instance.total),
      'used': ?const AsString().toJson(instance.used),
      'remaining': ?const AsString().toJson(instance.remaining),
    };

_PermissionHoursModel _$PermissionHoursModelFromJson(
  Map<String, dynamic> json,
) => _PermissionHoursModel(
  used: const AsString().fromJson(json['used']),
  remaining: const AsString().fromJson(json['remaining']),
  monthlyLimit: const AsString().fromJson(json['monthly_limit']),
);

Map<String, dynamic> _$PermissionHoursModelToJson(
  _PermissionHoursModel instance,
) => <String, dynamic>{
  'used': ?const AsString().toJson(instance.used),
  'remaining': ?const AsString().toJson(instance.remaining),
  'monthly_limit': ?const AsString().toJson(instance.monthlyLimit),
};
