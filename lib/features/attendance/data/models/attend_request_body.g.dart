// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attend_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendRequestBody _$AttendRequestBodyFromJson(Map<String, dynamic> json) =>
    _AttendRequestBody(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      type: json['type'] as String,
      askedNote: json['asked_note'] as String?,
    );

Map<String, dynamic> _$AttendRequestBodyToJson(_AttendRequestBody instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'type': instance.type,
      'asked_note': ?instance.askedNote,
    };
