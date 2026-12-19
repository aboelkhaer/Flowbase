// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complaint_update_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ComplaintUpdateRequestBody _$ComplaintUpdateRequestBodyFromJson(
  Map<String, dynamic> json,
) => _ComplaintUpdateRequestBody(
  status: json['status'] as String,
  adminNote: json['admin_note'] as String,
  adminTime: json['admin_time'] as String,
);

Map<String, dynamic> _$ComplaintUpdateRequestBodyToJson(
  _ComplaintUpdateRequestBody instance,
) => <String, dynamic>{
  'status': instance.status,
  'admin_note': instance.adminNote,
  'admin_time': instance.adminTime,
};
