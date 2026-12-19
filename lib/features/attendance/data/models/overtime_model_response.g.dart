// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overtime_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OvertimeModelResponse _$OvertimeModelResponseFromJson(
  Map<String, dynamic> json,
) => _OvertimeModelResponse(
  message: const AsString().fromJson(json['message']),
  overtimeBonus: const AsString().fromJson(json['overtime_bonus']),
);

Map<String, dynamic> _$OvertimeModelResponseToJson(
  _OvertimeModelResponse instance,
) => <String, dynamic>{
  'message': ?const AsString().toJson(instance.message),
  'overtime_bonus': ?const AsString().toJson(instance.overtimeBonus),
};
