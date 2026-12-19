// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complaint_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ComplaintModel _$ComplaintModelFromJson(Map<String, dynamic> json) =>
    _ComplaintModel(
      id: const AsInt().fromJson(json['id']),
      userName: const AsString().fromJson(json['user_name']),
      section: const AsString().fromJson(json['section']),
      role: const AsString().fromJson(json['role']),
      type: const AsString().fromJson(json['type']),
      userNote: const AsString().fromJson(json['user_note']),
      adminNote: const AsString().fromJson(json['admin_note']),
      managerNote: const AsString().fromJson(json['manager_note']),
      status: const AsString().fromJson(json['status']),
      managerTime: const AsString().fromJson(json['manager_time']),
      createdAt: const AsString().fromJson(json['created_at']),
    );

Map<String, dynamic> _$ComplaintModelToJson(_ComplaintModel instance) =>
    <String, dynamic>{
      'id': ?const AsInt().toJson(instance.id),
      'user_name': ?const AsString().toJson(instance.userName),
      'section': ?const AsString().toJson(instance.section),
      'role': ?const AsString().toJson(instance.role),
      'type': ?const AsString().toJson(instance.type),
      'user_note': ?const AsString().toJson(instance.userNote),
      'admin_note': ?const AsString().toJson(instance.adminNote),
      'manager_note': ?const AsString().toJson(instance.managerNote),
      'status': ?const AsString().toJson(instance.status),
      'manager_time': ?const AsString().toJson(instance.managerTime),
      'created_at': ?const AsString().toJson(instance.createdAt),
    };
