// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskModel _$TaskModelFromJson(Map<String, dynamic> json) => _TaskModel(
  id: const AsInt().fromJson(json['id']),
  title: const AsString().fromJson(json['title']),
  description: const AsString().fromJson(json['description']),
  status: const AsString().fromJson(json['status']),
  statusLabel: const AsString().fromJson(json['status_label']),
  priority: const AsString().fromJson(json['priority']),
  priorityLabel: const AsString().fromJson(json['priority_label']),
  dueDate: const AsString().fromJson(json['due_date']),
  company: nameFromJson(json['company']),
  section: nameFromJson(json['section']),
  creator: nameFromJson(json['creator']),
  assignees:
      (json['assignees'] as List<dynamic>?)
          ?.map((e) => TaskAssigneeModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TaskAssigneeModel>[],
);

Map<String, dynamic> _$TaskModelToJson(_TaskModel instance) =>
    <String, dynamic>{
      'id': ?const AsInt().toJson(instance.id),
      'title': ?const AsString().toJson(instance.title),
      'description': ?const AsString().toJson(instance.description),
      'status': ?const AsString().toJson(instance.status),
      'status_label': ?const AsString().toJson(instance.statusLabel),
      'priority': ?const AsString().toJson(instance.priority),
      'priority_label': ?const AsString().toJson(instance.priorityLabel),
      'due_date': ?const AsString().toJson(instance.dueDate),
      'company': ?instance.company,
      'section': ?instance.section,
      'creator': ?instance.creator,
      'assignees': instance.assignees.map((e) => e.toJson()).toList(),
    };

_TaskAssigneeModel _$TaskAssigneeModelFromJson(Map<String, dynamic> json) =>
    _TaskAssigneeModel(
      id: const AsInt().fromJson(json['id']),
      name: const AsString().fromJson(json['name']),
    );

Map<String, dynamic> _$TaskAssigneeModelToJson(_TaskAssigneeModel instance) =>
    <String, dynamic>{
      'id': ?const AsInt().toJson(instance.id),
      'name': ?const AsString().toJson(instance.name),
    };
