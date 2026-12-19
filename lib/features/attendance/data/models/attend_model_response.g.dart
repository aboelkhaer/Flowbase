// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attend_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendModelResponse _$AttendModelResponseFromJson(Map<String, dynamic> json) =>
    _AttendModelResponse(
      message: const AsString().fromJson(json['message']),
      requiresDelayReason: const AsBool().fromJson(
        json['requires_delay_reason'],
      ),
      delayMinutes: const AsString().fromJson(json['delay_minutes']),
    );

Map<String, dynamic> _$AttendModelResponseToJson(
  _AttendModelResponse instance,
) => <String, dynamic>{
  'message': ?const AsString().toJson(instance.message),
  'requires_delay_reason': ?const AsBool().toJson(instance.requiresDelayReason),
  'delay_minutes': ?const AsString().toJson(instance.delayMinutes),
};
