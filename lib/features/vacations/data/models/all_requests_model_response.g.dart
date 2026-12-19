// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_requests_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllRequestsModelResponse _$AllRequestsModelResponseFromJson(
  Map<String, dynamic> json,
) => _AllRequestsModelResponse(
  all:
      (json['all'] as List<dynamic>?)
          ?.map((e) => VacationRequestModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VacationRequestModel>[],
  pending:
      (json['pending'] as List<dynamic>?)
          ?.map((e) => VacationRequestModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VacationRequestModel>[],
);

Map<String, dynamic> _$AllRequestsModelResponseToJson(
  _AllRequestsModelResponse instance,
) => <String, dynamic>{
  'all': instance.all.map((e) => e.toJson()).toList(),
  'pending': instance.pending.map((e) => e.toJson()).toList(),
};
