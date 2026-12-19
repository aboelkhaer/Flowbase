// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complaint_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ComplaintRequestBody _$ComplaintRequestBodyFromJson(
  Map<String, dynamic> json,
) => _ComplaintRequestBody(
  type: json['type'] as String,
  userNote: json['user_note'] as String,
);

Map<String, dynamic> _$ComplaintRequestBodyToJson(
  _ComplaintRequestBody instance,
) => <String, dynamic>{'type': instance.type, 'user_note': instance.userNote};
