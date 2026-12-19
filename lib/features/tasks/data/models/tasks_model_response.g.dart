// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TasksModelResponse _$TasksModelResponseFromJson(Map<String, dynamic> json) =>
    _TasksModelResponse(
      canCreate: const AsBool().fromJson(json['can_create']),
      canUpdate: const AsBool().fromJson(json['can_update']),
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TaskModel>[],
    );

Map<String, dynamic> _$TasksModelResponseToJson(_TasksModelResponse instance) =>
    <String, dynamic>{
      'can_create': ?const AsBool().toJson(instance.canCreate),
      'can_update': ?const AsBool().toJson(instance.canUpdate),
      'data': instance.data.map((e) => e.toJson()).toList(),
    };
