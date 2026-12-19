// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vacations_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VacationsModelResponse _$VacationsModelResponseFromJson(
  Map<String, dynamic> json,
) => _VacationsModelResponse(
  hasRead: const AsBool().fromJson(json['has_read']),
  mustAcknowledge: const AsBool().fromJson(json['must_acknowledge']),
  message: const AsString().fromJson(json['message']),
  instructions: json['instructions'] == null
      ? null
      : VacationPolicyModel.fromJson(
          json['instructions'] as Map<String, dynamic>,
        ),
  types:
      (json['types'] as List<dynamic>?)
          ?.map((e) => VacationTypeModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VacationTypeModel>[],
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => VacationRequestModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VacationRequestModel>[],
);

Map<String, dynamic> _$VacationsModelResponseToJson(
  _VacationsModelResponse instance,
) => <String, dynamic>{
  'has_read': ?const AsBool().toJson(instance.hasRead),
  'must_acknowledge': ?const AsBool().toJson(instance.mustAcknowledge),
  'message': ?const AsString().toJson(instance.message),
  'instructions': ?instance.instructions?.toJson(),
  'types': instance.types.map((e) => e.toJson()).toList(),
  'data': instance.data.map((e) => e.toJson()).toList(),
};

_VacationPolicyModel _$VacationPolicyModelFromJson(Map<String, dynamic> json) =>
    _VacationPolicyModel(
      version: const AsString().fromJson(json['version']),
      title: const AsString().fromJson(json['title']),
      content: const AsString().fromJson(json['content']),
    );

Map<String, dynamic> _$VacationPolicyModelToJson(
  _VacationPolicyModel instance,
) => <String, dynamic>{
  'version': ?const AsString().toJson(instance.version),
  'title': ?const AsString().toJson(instance.title),
  'content': ?const AsString().toJson(instance.content),
};

_VacationTypeModel _$VacationTypeModelFromJson(Map<String, dynamic> json) =>
    _VacationTypeModel(
      value: const AsString().fromJson(json['value']),
      label: const AsString().fromJson(json['label']),
      form: const AsString().fromJson(json['form']),
      fields: json['fields'] == null
          ? const <String>[]
          : stringListFromJson(json['fields']),
      deductsBalance: const AsBool().fromJson(json['deducts_balance']),
      unit: const AsString().fromJson(json['unit']),
      monthlyHoursLimit: const AsString().fromJson(json['monthly_hours_limit']),
    );

Map<String, dynamic> _$VacationTypeModelToJson(
  _VacationTypeModel instance,
) => <String, dynamic>{
  'value': ?const AsString().toJson(instance.value),
  'label': ?const AsString().toJson(instance.label),
  'form': ?const AsString().toJson(instance.form),
  'fields': instance.fields,
  'deducts_balance': ?const AsBool().toJson(instance.deductsBalance),
  'unit': ?const AsString().toJson(instance.unit),
  'monthly_hours_limit': ?const AsString().toJson(instance.monthlyHoursLimit),
};

_VacationRequestModel _$VacationRequestModelFromJson(
  Map<String, dynamic> json,
) => _VacationRequestModel(
  id: const AsInt().fromJson(json['id']),
  userName: const AsString().fromJson(json['user_name']),
  section: const AsString().fromJson(json['section']),
  role: const AsString().fromJson(json['role']),
  type: const AsString().fromJson(json['type']),
  startDate: const AsString().fromJson(json['start_date']),
  endDate: const AsString().fromJson(json['end_date']),
  daysCount: const AsString().fromJson(json['days_count']),
  hours: const AsString().fromJson(json['hours']),
  fromTime: const AsString().fromJson(json['from_time']),
  toTime: const AsString().fromJson(json['to_time']),
  requests: const AsString().fromJson(json['requests']),
  note: const AsString().fromJson(json['note']),
  userNote: const AsString().fromJson(json['user_note']),
  adminNote: const AsString().fromJson(json['admin_note']),
  managerTime: const AsString().fromJson(json['manager_time']),
  status: const AsString().fromJson(json['status']),
  vacationCounts: const AsString().fromJson(json['vacation_counts']),
  createdAt: const AsString().fromJson(json['created_at']),
);

Map<String, dynamic> _$VacationRequestModelToJson(
  _VacationRequestModel instance,
) => <String, dynamic>{
  'id': ?const AsInt().toJson(instance.id),
  'user_name': ?const AsString().toJson(instance.userName),
  'section': ?const AsString().toJson(instance.section),
  'role': ?const AsString().toJson(instance.role),
  'type': ?const AsString().toJson(instance.type),
  'start_date': ?const AsString().toJson(instance.startDate),
  'end_date': ?const AsString().toJson(instance.endDate),
  'days_count': ?const AsString().toJson(instance.daysCount),
  'hours': ?const AsString().toJson(instance.hours),
  'from_time': ?const AsString().toJson(instance.fromTime),
  'to_time': ?const AsString().toJson(instance.toTime),
  'requests': ?const AsString().toJson(instance.requests),
  'note': ?const AsString().toJson(instance.note),
  'user_note': ?const AsString().toJson(instance.userNote),
  'admin_note': ?const AsString().toJson(instance.adminNote),
  'manager_time': ?const AsString().toJson(instance.managerTime),
  'status': ?const AsString().toJson(instance.status),
  'vacation_counts': ?const AsString().toJson(instance.vacationCounts),
  'created_at': ?const AsString().toJson(instance.createdAt),
};
