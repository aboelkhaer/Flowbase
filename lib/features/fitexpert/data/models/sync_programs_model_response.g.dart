// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_programs_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncProgramsModelResponse _$SyncProgramsModelResponseFromJson(
  Map<String, dynamic> json,
) => _SyncProgramsModelResponse(
  message: const AsString().fromJson(json['message']),
  recordsInserted: const AsInt().fromJson(json['records_inserted']),
  recordsSkipped: const AsInt().fromJson(json['records_skipped']),
);

Map<String, dynamic> _$SyncProgramsModelResponseToJson(
  _SyncProgramsModelResponse instance,
) => <String, dynamic>{
  'message': ?const AsString().toJson(instance.message),
  'records_inserted': ?const AsInt().toJson(instance.recordsInserted),
  'records_skipped': ?const AsInt().toJson(instance.recordsSkipped),
};
