// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceModelResponse _$AttendanceModelResponseFromJson(
  Map<String, dynamic> json,
) => _AttendanceModelResponse(
  percentage: const AsString().fromJson(json['percentage']),
  records:
      (_readRecords(json, 'records') as List<dynamic>?)
          ?.map(
            (e) => AttendanceRecordModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <AttendanceRecordModel>[],
);

Map<String, dynamic> _$AttendanceModelResponseToJson(
  _AttendanceModelResponse instance,
) => <String, dynamic>{
  'percentage': ?const AsString().toJson(instance.percentage),
  'records': instance.records.map((e) => e.toJson()).toList(),
};

_AttendanceRecordModel _$AttendanceRecordModelFromJson(
  Map<String, dynamic> json,
) => _AttendanceRecordModel(
  id: const AsInt().fromJson(json['id']),
  date: const AsString().fromJson(json['date']),
  attend: const AsString().fromJson(json['attend']),
  leave: const AsString().fromJson(json['leave']),
  delay: const AsString().fromJson(json['delay']),
  points: const AsString().fromJson(json['points']),
  userName: const AsString().fromJson(json['user_name']),
  timeAtWork: const AsString().fromJson(json['time_in_SSt']),
  askedNote: const AsString().fromJson(json['asked_note']),
  reportProblems: const AsString().fromJson(json['report_problems']),
  totalOvertimeHours: const AsString().fromJson(json['total_overtime_hours']),
);

Map<String, dynamic> _$AttendanceRecordModelToJson(
  _AttendanceRecordModel instance,
) => <String, dynamic>{
  'id': ?const AsInt().toJson(instance.id),
  'date': ?const AsString().toJson(instance.date),
  'attend': ?const AsString().toJson(instance.attend),
  'leave': ?const AsString().toJson(instance.leave),
  'delay': ?const AsString().toJson(instance.delay),
  'points': ?const AsString().toJson(instance.points),
  'user_name': ?const AsString().toJson(instance.userName),
  'time_in_SSt': ?const AsString().toJson(instance.timeAtWork),
  'asked_note': ?const AsString().toJson(instance.askedNote),
  'report_problems': ?const AsString().toJson(instance.reportProblems),
  'total_overtime_hours': ?const AsString().toJson(instance.totalOvertimeHours),
};
