// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vacation_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VacationRequestBody _$VacationRequestBodyFromJson(Map<String, dynamic> json) =>
    _VacationRequestBody(
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String?,
      type: json['type'] as String,
      note: json['note'] as String,
      fromTime: json['from_time'] as String?,
      toTime: json['to_time'] as String?,
    );

Map<String, dynamic> _$VacationRequestBodyToJson(
  _VacationRequestBody instance,
) => <String, dynamic>{
  'start_date': instance.startDate,
  'end_date': ?instance.endDate,
  'type': instance.type,
  'note': instance.note,
  'from_time': ?instance.fromTime,
  'to_time': ?instance.toTime,
};
