// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_wallet_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserWalletModelResponse _$UserWalletModelResponseFromJson(
  Map<String, dynamic> json,
) => _UserWalletModelResponse(
  wallet: json['wallet'] == null
      ? null
      : WalletSummaryModel.fromJson(json['wallet'] as Map<String, dynamic>),
  thisMonth: json['this_month'] == null
      ? null
      : WalletMonthModel.fromJson(json['this_month'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UserWalletModelResponseToJson(
  _UserWalletModelResponse instance,
) => <String, dynamic>{
  'wallet': ?instance.wallet?.toJson(),
  'this_month': ?instance.thisMonth?.toJson(),
};

_WalletSummaryModel _$WalletSummaryModelFromJson(Map<String, dynamic> json) =>
    _WalletSummaryModel(
      availableBalance: const AsString().fromJson(json['available_balance']),
      salary: const AsString().fromJson(json['salary']),
      overTime: const AsString().fromJson(json['over_time']),
      bounce: const AsString().fromJson(json['bounce']),
      totalDeduction: const AsString().fromJson(json['total_deduction']),
      createdAt: const AsString().fromJson(json['created_at']),
    );

Map<String, dynamic> _$WalletSummaryModelToJson(_WalletSummaryModel instance) =>
    <String, dynamic>{
      'available_balance': ?const AsString().toJson(instance.availableBalance),
      'salary': ?const AsString().toJson(instance.salary),
      'over_time': ?const AsString().toJson(instance.overTime),
      'bounce': ?const AsString().toJson(instance.bounce),
      'total_deduction': ?const AsString().toJson(instance.totalDeduction),
      'created_at': ?const AsString().toJson(instance.createdAt),
    };

_WalletMonthModel _$WalletMonthModelFromJson(Map<String, dynamic> json) =>
    _WalletMonthModel(
      totalEarnings: const AsString().fromJson(json['total_earnings']),
      totalDeduction: const AsString().fromJson(json['total_deduction']),
      overTimeHours: const AsString().fromJson(json['over_time_hours']),
      payroleDate: const AsString().fromJson(json['payrole_date']),
      createdAt: const AsString().fromJson(json['created_at']),
    );

Map<String, dynamic> _$WalletMonthModelToJson(_WalletMonthModel instance) =>
    <String, dynamic>{
      'total_earnings': ?const AsString().toJson(instance.totalEarnings),
      'total_deduction': ?const AsString().toJson(instance.totalDeduction),
      'over_time_hours': ?const AsString().toJson(instance.overTimeHours),
      'payrole_date': ?const AsString().toJson(instance.payroleDate),
      'created_at': ?const AsString().toJson(instance.createdAt),
    };
