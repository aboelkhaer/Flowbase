// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeModelResponse _$HomeModelResponseFromJson(Map<String, dynamic> json) =>
    _HomeModelResponse(
      data: json['data'] == null
          ? null
          : HomeDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HomeModelResponseToJson(_HomeModelResponse instance) =>
    <String, dynamic>{'data': ?instance.data?.toJson()};

_HomeDataModel _$HomeDataModelFromJson(Map<String, dynamic> json) =>
    _HomeDataModel(
      personal: json['personal'] == null
          ? null
          : HomePersonalModel.fromJson(
              json['personal'] as Map<String, dynamic>,
            ),
      management: json['management'] as Map<String, dynamic>?,
      features: optionalStringListFromJson(json['features']),
    );

Map<String, dynamic> _$HomeDataModelToJson(_HomeDataModel instance) =>
    <String, dynamic>{
      'personal': ?instance.personal?.toJson(),
      'management': ?instance.management,
      'features': ?instance.features,
    };

_HomePersonalModel _$HomePersonalModelFromJson(Map<String, dynamic> json) =>
    _HomePersonalModel(
      user: json['user'] == null
          ? null
          : HomeUserBriefModel.fromJson(json['user'] as Map<String, dynamic>),
      attendance: json['attendance'] == null
          ? null
          : HomeAttendanceSnapshotModel.fromJson(
              json['attendance'] as Map<String, dynamic>,
            ),
      leave: json['leave'] == null
          ? null
          : HomeLeaveSnapshotModel.fromJson(
              json['leave'] as Map<String, dynamic>,
            ),
      payroll: json['payroll'] == null
          ? null
          : HomePayrollSnapshotModel.fromJson(
              json['payroll'] as Map<String, dynamic>,
            ),
      salesTargets: json['sales_targets'] == null
          ? null
          : HomeSalesTargetsSnapshotModel.fromJson(
              json['sales_targets'] as Map<String, dynamic>,
            ),
      notifications: json['notifications'] == null
          ? null
          : HomeNotificationsSnapshotModel.fromJson(
              json['notifications'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$HomePersonalModelToJson(_HomePersonalModel instance) =>
    <String, dynamic>{
      'user': ?instance.user?.toJson(),
      'attendance': ?instance.attendance?.toJson(),
      'leave': ?instance.leave?.toJson(),
      'payroll': ?instance.payroll?.toJson(),
      'sales_targets': ?instance.salesTargets?.toJson(),
      'notifications': ?instance.notifications?.toJson(),
    };

_HomeUserBriefModel _$HomeUserBriefModelFromJson(Map<String, dynamic> json) =>
    _HomeUserBriefModel(
      id: const AsInt().fromJson(json['id']),
      name: const AsString().fromJson(json['name']),
      jobTitle: const AsString().fromJson(json['job_title']),
      section: json['section'] == null
          ? null
          : HomeNamedRefModel.fromJson(json['section'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HomeUserBriefModelToJson(_HomeUserBriefModel instance) =>
    <String, dynamic>{
      'id': ?const AsInt().toJson(instance.id),
      'name': ?const AsString().toJson(instance.name),
      'job_title': ?const AsString().toJson(instance.jobTitle),
      'section': ?instance.section?.toJson(),
    };

_HomeNamedRefModel _$HomeNamedRefModelFromJson(Map<String, dynamic> json) =>
    _HomeNamedRefModel(
      id: const AsInt().fromJson(json['id']),
      name: const AsString().fromJson(json['name']),
    );

Map<String, dynamic> _$HomeNamedRefModelToJson(_HomeNamedRefModel instance) =>
    <String, dynamic>{
      'id': ?const AsInt().toJson(instance.id),
      'name': ?const AsString().toJson(instance.name),
    };

_HomeAttendanceSnapshotModel _$HomeAttendanceSnapshotModelFromJson(
  Map<String, dynamic> json,
) => _HomeAttendanceSnapshotModel(
  workDate: const AsString().fromJson(json['work_date']),
  status: const AsString().fromJson(json['status']),
  shift: json['shift'] == null
      ? null
      : HomeShiftModel.fromJson(json['shift'] as Map<String, dynamic>),
  checkedInAt: const AsString().fromJson(json['checked_in_at']),
  checkedOutAt: const AsString().fromJson(json['checked_out_at']),
  lateMinutes: const AsInt().fromJson(json['late_minutes']),
  earlyMinutes: const AsInt().fromJson(json['early_minutes']),
);

Map<String, dynamic> _$HomeAttendanceSnapshotModelToJson(
  _HomeAttendanceSnapshotModel instance,
) => <String, dynamic>{
  'work_date': ?const AsString().toJson(instance.workDate),
  'status': ?const AsString().toJson(instance.status),
  'shift': ?instance.shift?.toJson(),
  'checked_in_at': ?const AsString().toJson(instance.checkedInAt),
  'checked_out_at': ?const AsString().toJson(instance.checkedOutAt),
  'late_minutes': ?const AsInt().toJson(instance.lateMinutes),
  'early_minutes': ?const AsInt().toJson(instance.earlyMinutes),
};

_HomeShiftModel _$HomeShiftModelFromJson(Map<String, dynamic> json) =>
    _HomeShiftModel(
      name: const AsString().fromJson(json['name']),
      startsAt: const AsString().fromJson(json['starts_at']),
      endsAt: const AsString().fromJson(json['ends_at']),
    );

Map<String, dynamic> _$HomeShiftModelToJson(_HomeShiftModel instance) =>
    <String, dynamic>{
      'name': ?const AsString().toJson(instance.name),
      'starts_at': ?const AsString().toJson(instance.startsAt),
      'ends_at': ?const AsString().toJson(instance.endsAt),
    };

_HomeLeaveSnapshotModel _$HomeLeaveSnapshotModelFromJson(
  Map<String, dynamic> json,
) => _HomeLeaveSnapshotModel(
  balances: json['balances'] == null
      ? null
      : HomeLeaveBalancesModel.fromJson(
          json['balances'] as Map<String, dynamic>,
        ),
  permissionHoursRemaining: const AsInt().fromJson(
    json['permission_hours_remaining'],
  ),
  pendingCount: const AsInt().fromJson(json['pending_count']),
);

Map<String, dynamic> _$HomeLeaveSnapshotModelToJson(
  _HomeLeaveSnapshotModel instance,
) => <String, dynamic>{
  'balances': ?instance.balances?.toJson(),
  'permission_hours_remaining': ?const AsInt().toJson(
    instance.permissionHoursRemaining,
  ),
  'pending_count': ?const AsInt().toJson(instance.pendingCount),
};

_HomeLeaveBalancesModel _$HomeLeaveBalancesModelFromJson(
  Map<String, dynamic> json,
) => _HomeLeaveBalancesModel(
  regular: const AsInt().fromJson(json['regular']),
  sick: const AsInt().fromJson(json['sick']),
  emergency: const AsInt().fromJson(json['emergency']),
);

Map<String, dynamic> _$HomeLeaveBalancesModelToJson(
  _HomeLeaveBalancesModel instance,
) => <String, dynamic>{
  'regular': ?const AsInt().toJson(instance.regular),
  'sick': ?const AsInt().toJson(instance.sick),
  'emergency': ?const AsInt().toJson(instance.emergency),
};

_HomePayrollSnapshotModel _$HomePayrollSnapshotModelFromJson(
  Map<String, dynamic> json,
) => _HomePayrollSnapshotModel(
  month: const AsString().fromJson(json['month']),
  netSalary: const AsString().fromJson(json['net_salary']),
  hasSalary: const AsBool().fromJson(json['has_salary']),
  snapshotMissing: const AsBool().fromJson(json['snapshot_missing']),
);

Map<String, dynamic> _$HomePayrollSnapshotModelToJson(
  _HomePayrollSnapshotModel instance,
) => <String, dynamic>{
  'month': ?const AsString().toJson(instance.month),
  'net_salary': ?const AsString().toJson(instance.netSalary),
  'has_salary': ?const AsBool().toJson(instance.hasSalary),
  'snapshot_missing': ?const AsBool().toJson(instance.snapshotMissing),
};

_HomeSalesTargetsSnapshotModel _$HomeSalesTargetsSnapshotModelFromJson(
  Map<String, dynamic> json,
) => _HomeSalesTargetsSnapshotModel(
  assigned: const AsInt().fromJson(json['assigned']),
  current: const AsInt().fromJson(json['current']),
  notLinked: const AsInt().fromJson(json['not_linked']),
  met: const AsInt().fromJson(json['met']),
);

Map<String, dynamic> _$HomeSalesTargetsSnapshotModelToJson(
  _HomeSalesTargetsSnapshotModel instance,
) => <String, dynamic>{
  'assigned': ?const AsInt().toJson(instance.assigned),
  'current': ?const AsInt().toJson(instance.current),
  'not_linked': ?const AsInt().toJson(instance.notLinked),
  'met': ?const AsInt().toJson(instance.met),
};

_HomeNotificationsSnapshotModel _$HomeNotificationsSnapshotModelFromJson(
  Map<String, dynamic> json,
) => _HomeNotificationsSnapshotModel(
  unreadCount: const AsInt().fromJson(json['unread_count']),
);

Map<String, dynamic> _$HomeNotificationsSnapshotModelToJson(
  _HomeNotificationsSnapshotModel instance,
) => <String, dynamic>{
  'unread_count': ?const AsInt().toJson(instance.unreadCount),
};
