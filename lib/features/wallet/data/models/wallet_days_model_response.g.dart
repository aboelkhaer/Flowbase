// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_days_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WalletDaysModelResponse _$WalletDaysModelResponseFromJson(
  Map<String, dynamic> json,
) => _WalletDaysModelResponse(
  balance: const AsString().fromJson(json['balance']),
  days:
      (json['days'] as List<dynamic>?)
          ?.map((e) => WalletDayModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WalletDayModel>[],
);

Map<String, dynamic> _$WalletDaysModelResponseToJson(
  _WalletDaysModelResponse instance,
) => <String, dynamic>{
  'balance': ?const AsString().toJson(instance.balance),
  'days': instance.days.map((e) => e.toJson()).toList(),
};

_WalletDayModel _$WalletDayModelFromJson(Map<String, dynamic> json) =>
    _WalletDayModel(
      date: const AsString().fromJson(_readDate(json, 'date')),
      salaryOfDay: const AsString().fromJson(json['salary_of_day']),
      bonus: const AsString().fromJson(json['bonus']),
      deduction: const AsString().fromJson(json['deduction']),
    );

Map<String, dynamic> _$WalletDayModelToJson(_WalletDayModel instance) =>
    <String, dynamic>{
      'date': ?const AsString().toJson(instance.date),
      'salary_of_day': ?const AsString().toJson(instance.salaryOfDay),
      'bonus': ?const AsString().toJson(instance.bonus),
      'deduction': ?const AsString().toJson(instance.deduction),
    };
