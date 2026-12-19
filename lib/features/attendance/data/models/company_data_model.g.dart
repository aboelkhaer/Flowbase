// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CompanyDataModel _$CompanyDataModelFromJson(Map<String, dynamic> json) =>
    _CompanyDataModel(
      companyLatitude: const AsDouble().fromJson(json['company_latitude']),
      companyLongitude: const AsDouble().fromJson(json['company_longitude']),
      allowedSpace: const AsDouble().fromJson(json['allowed_space']),
      attendTime: const AsString().fromJson(json['attend_time']),
      leaveTime: const AsString().fromJson(json['leave_time']),
      timeWorked: const AsString().fromJson(json['time_worked']),
      sinceClockIn: const AsString().fromJson(json['since_clock_in']),
      breakIn: const AsString().fromJson(json['break_in']),
      breakOut: const AsString().fromJson(json['break_out']),
      breakRound: const AsString().fromJson(json['break_round']),
      overTimeIn: const AsString().fromJson(json['over_time_in']),
      overTimeOut: const AsString().fromJson(json['over_time_out']),
      overTimeRound: const AsString().fromJson(json['over_time_round']),
      overtimeStatus: const AsBool().fromJson(json['overtime_status']),
    );

Map<String, dynamic> _$CompanyDataModelToJson(_CompanyDataModel instance) =>
    <String, dynamic>{
      'company_latitude': ?const AsDouble().toJson(instance.companyLatitude),
      'company_longitude': ?const AsDouble().toJson(instance.companyLongitude),
      'allowed_space': ?const AsDouble().toJson(instance.allowedSpace),
      'attend_time': ?const AsString().toJson(instance.attendTime),
      'leave_time': ?const AsString().toJson(instance.leaveTime),
      'time_worked': ?const AsString().toJson(instance.timeWorked),
      'since_clock_in': ?const AsString().toJson(instance.sinceClockIn),
      'break_in': ?const AsString().toJson(instance.breakIn),
      'break_out': ?const AsString().toJson(instance.breakOut),
      'break_round': ?const AsString().toJson(instance.breakRound),
      'over_time_in': ?const AsString().toJson(instance.overTimeIn),
      'over_time_out': ?const AsString().toJson(instance.overTimeOut),
      'over_time_round': ?const AsString().toJson(instance.overTimeRound),
      'overtime_status': ?const AsBool().toJson(instance.overtimeStatus),
    };
