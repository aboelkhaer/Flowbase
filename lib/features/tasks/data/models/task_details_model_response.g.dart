// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_details_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskDetailsModelResponse _$TaskDetailsModelResponseFromJson(
  Map<String, dynamic> json,
) => _TaskDetailsModelResponse(
  data: json['data'] == null
      ? null
      : TaskModel.fromJson(json['data'] as Map<String, dynamic>),
  canUpdate: const AsBool().fromJson(json['can_update']),
);

Map<String, dynamic> _$TaskDetailsModelResponseToJson(
  _TaskDetailsModelResponse instance,
) => <String, dynamic>{
  'data': ?instance.data?.toJson(),
  'can_update': ?const AsBool().toJson(instance.canUpdate),
};
