// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignInRequestBody _$SignInRequestBodyFromJson(Map<String, dynamic> json) =>
    _SignInRequestBody(
      email: json['email'] as String,
      password: json['password'] as String,
      fcmToken: json['fcm_token'] as String,
    );

Map<String, dynamic> _$SignInRequestBodyToJson(_SignInRequestBody instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'fcm_token': instance.fcmToken,
    };
