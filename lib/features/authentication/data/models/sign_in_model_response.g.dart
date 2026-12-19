// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignInModelResponse _$SignInModelResponseFromJson(Map<String, dynamic> json) =>
    _SignInModelResponse(
      token: json['token'] as String?,
      user: json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignInModelResponseToJson(
  _SignInModelResponse instance,
) => <String, dynamic>{
  'token': ?instance.token,
  'user': ?instance.user?.toJson(),
};
