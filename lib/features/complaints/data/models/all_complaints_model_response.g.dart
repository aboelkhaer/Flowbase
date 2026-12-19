// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_complaints_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllComplaintsModelResponse _$AllComplaintsModelResponseFromJson(
  Map<String, dynamic> json,
) => _AllComplaintsModelResponse(
  all:
      (json['all'] as List<dynamic>?)
          ?.map((e) => ComplaintModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ComplaintModel>[],
  pending:
      (json['pending'] as List<dynamic>?)
          ?.map((e) => ComplaintModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ComplaintModel>[],
);

Map<String, dynamic> _$AllComplaintsModelResponseToJson(
  _AllComplaintsModelResponse instance,
) => <String, dynamic>{
  'all': instance.all.map((e) => e.toJson()).toList(),
  'pending': instance.pending.map((e) => e.toJson()).toList(),
};
