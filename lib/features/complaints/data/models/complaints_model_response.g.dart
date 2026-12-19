// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complaints_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ComplaintsModelResponse _$ComplaintsModelResponseFromJson(
  Map<String, dynamic> json,
) => _ComplaintsModelResponse(
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => ComplaintModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ComplaintModel>[],
);

Map<String, dynamic> _$ComplaintsModelResponseToJson(
  _ComplaintsModelResponse instance,
) => <String, dynamic>{'data': instance.data.map((e) => e.toJson()).toList()};
