// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: const AsInt().fromJson(json['id']),
  name: json['name'] as String? ?? '',
  email: json['email'] as String? ?? '',
  phone: const AsString().fromJson(json['phone']),
  sectionId: const AsInt().fromJson(json['section_id']),
  sectionName: json['section_name'] as String?,
  section: json['section'] == null
      ? null
      : SectionRefModel.fromJson(json['section'] as Map<String, dynamic>),
  company: json['company'] == null
      ? null
      : TenantCompanyModel.fromJson(json['company'] as Map<String, dynamic>),
  manager: json['manager'] == null
      ? null
      : ManagerModel.fromJson(json['manager'] as Map<String, dynamic>),
  roles: json['roles'] == null
      ? const <String>[]
      : stringListFromJson(json['roles']),
  roleKind: json['role_kind'] as String?,
  permissions: json['permissions'] == null
      ? const <String>[]
      : stringListFromJson(json['permissions']),
  features: json['features'] == null
      ? const <String>[]
      : stringListFromJson(json['features']),
  can: json['can'] == null
      ? const <String, bool>{}
      : abilitiesFromJson(json['can']),
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': ?const AsInt().toJson(instance.id),
      'name': instance.name,
      'email': instance.email,
      'phone': ?const AsString().toJson(instance.phone),
      'section_id': ?const AsInt().toJson(instance.sectionId),
      'section_name': ?instance.sectionName,
      'section': ?instance.section?.toJson(),
      'company': ?instance.company?.toJson(),
      'manager': ?instance.manager?.toJson(),
      'roles': instance.roles,
      'role_kind': ?instance.roleKind,
      'permissions': instance.permissions,
      'features': instance.features,
      'can': instance.can,
      'updated_at': ?instance.updatedAt,
    };

_SectionRefModel _$SectionRefModelFromJson(Map<String, dynamic> json) =>
    _SectionRefModel(
      id: const AsInt().fromJson(json['id']),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$SectionRefModelToJson(_SectionRefModel instance) =>
    <String, dynamic>{
      'id': ?const AsInt().toJson(instance.id),
      'name': ?instance.name,
    };

_TenantCompanyModel _$TenantCompanyModelFromJson(Map<String, dynamic> json) =>
    _TenantCompanyModel(
      id: const AsInt().fromJson(json['id']),
      name: json['name'] as String?,
      slug: json['slug'] as String?,
    );

Map<String, dynamic> _$TenantCompanyModelToJson(_TenantCompanyModel instance) =>
    <String, dynamic>{
      'id': ?const AsInt().toJson(instance.id),
      'name': ?instance.name,
      'slug': ?instance.slug,
    };

_ManagerModel _$ManagerModelFromJson(Map<String, dynamic> json) =>
    _ManagerModel(
      id: const AsInt().fromJson(json['id']),
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: const AsString().fromJson(json['phone']),
    );

Map<String, dynamic> _$ManagerModelToJson(_ManagerModel instance) =>
    <String, dynamic>{
      'id': ?const AsInt().toJson(instance.id),
      'name': ?instance.name,
      'email': ?instance.email,
      'phone': ?const AsString().toJson(instance.phone),
    };
