// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permission_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PermissionModelResponse _$PermissionModelResponseFromJson(
  Map<String, dynamic> json,
) => _PermissionModelResponse(
  data: json['data'] == null
      ? null
      : UserModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PermissionModelResponseToJson(
  _PermissionModelResponse instance,
) => <String, dynamic>{'data': ?instance.data?.toJson()};
