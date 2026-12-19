// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfileModelResponse _$UserProfileModelResponseFromJson(
  Map<String, dynamic> json,
) => _UserProfileModelResponse(
  personalData: json['personal_data'] == null
      ? null
      : ProfilePersonalDataModel.fromJson(
          json['personal_data'] as Map<String, dynamic>,
        ),
  wallet: json['wallet'] == null
      ? null
      : ProfileWalletModel.fromJson(json['wallet'] as Map<String, dynamic>),
  attendance: json['attendance'] == null
      ? null
      : ProfileAttendanceModel.fromJson(
          json['attendance'] as Map<String, dynamic>,
        ),
  vacations: json['vacations'] == null
      ? null
      : ProfileVacationsModel.fromJson(
          json['vacations'] as Map<String, dynamic>,
        ),
  errors: json['errors'] == null
      ? null
      : ProfileErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
  percentage: json['percentage'] == null
      ? null
      : ProfilePercentageModel.fromJson(
          json['percentage'] as Map<String, dynamic>,
        ),
  teamPerformance: json['team_performance'] == null
      ? null
      : ProfileTeamPerformanceModel.fromJson(
          json['team_performance'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$UserProfileModelResponseToJson(
  _UserProfileModelResponse instance,
) => <String, dynamic>{
  'personal_data': ?instance.personalData?.toJson(),
  'wallet': ?instance.wallet?.toJson(),
  'attendance': ?instance.attendance?.toJson(),
  'vacations': ?instance.vacations?.toJson(),
  'errors': ?instance.errors?.toJson(),
  'percentage': ?instance.percentage?.toJson(),
  'team_performance': ?instance.teamPerformance?.toJson(),
};

_ProfilePersonalDataModel _$ProfilePersonalDataModelFromJson(
  Map<String, dynamic> json,
) => _ProfilePersonalDataModel(
  name: const AsString().fromJson(json['name']),
  sectionName: const AsString().fromJson(json['section_name']),
  site: const AsString().fromJson(json['site']),
  email: const AsString().fromJson(json['email']),
  birthdayDate: const AsString().fromJson(json['birthday_date']),
  joinDate: const AsString().fromJson(json['join_date']),
  address: const AsString().fromJson(json['address']),
  phone: const AsString().fromJson(json['phone']),
  gender: const AsString().fromJson(json['gender']),
  status: const AsString().fromJson(json['status']),
  profileImage: const AsString().fromJson(json['profile_image']),
);

Map<String, dynamic> _$ProfilePersonalDataModelToJson(
  _ProfilePersonalDataModel instance,
) => <String, dynamic>{
  'name': ?const AsString().toJson(instance.name),
  'section_name': ?const AsString().toJson(instance.sectionName),
  'site': ?const AsString().toJson(instance.site),
  'email': ?const AsString().toJson(instance.email),
  'birthday_date': ?const AsString().toJson(instance.birthdayDate),
  'join_date': ?const AsString().toJson(instance.joinDate),
  'address': ?const AsString().toJson(instance.address),
  'phone': ?const AsString().toJson(instance.phone),
  'gender': ?const AsString().toJson(instance.gender),
  'status': ?const AsString().toJson(instance.status),
  'profile_image': ?const AsString().toJson(instance.profileImage),
};

_ProfileWalletModel _$ProfileWalletModelFromJson(Map<String, dynamic> json) =>
    _ProfileWalletModel(
      salary: const AsString().fromJson(json['salary']),
      netSalary: const AsString().fromJson(json['net_salary']),
      bonus: const AsString().fromJson(json['bonus']),
      deduction: const AsString().fromJson(json['deduction']),
    );

Map<String, dynamic> _$ProfileWalletModelToJson(_ProfileWalletModel instance) =>
    <String, dynamic>{
      'salary': ?const AsString().toJson(instance.salary),
      'net_salary': ?const AsString().toJson(instance.netSalary),
      'bonus': ?const AsString().toJson(instance.bonus),
      'deduction': ?const AsString().toJson(instance.deduction),
    };

_ProfileAttendanceModel _$ProfileAttendanceModelFromJson(
  Map<String, dynamic> json,
) => _ProfileAttendanceModel(
  totalDelay: const AsString().fromJson(json['total_delay']),
  totalAttendTime: const AsString().fromJson(json['total_attend_time']),
);

Map<String, dynamic> _$ProfileAttendanceModelToJson(
  _ProfileAttendanceModel instance,
) => <String, dynamic>{
  'total_delay': ?const AsString().toJson(instance.totalDelay),
  'total_attend_time': ?const AsString().toJson(instance.totalAttendTime),
};

_ProfileVacationsModel _$ProfileVacationsModelFromJson(
  Map<String, dynamic> json,
) => _ProfileVacationsModel(
  vacationCount: const AsString().fromJson(json['vacation_count']),
  permissionCount: const AsString().fromJson(json['permission_count']),
  pendingCount: const AsString().fromJson(json['pending_count']),
);

Map<String, dynamic> _$ProfileVacationsModelToJson(
  _ProfileVacationsModel instance,
) => <String, dynamic>{
  'vacation_count': ?const AsString().toJson(instance.vacationCount),
  'permission_count': ?const AsString().toJson(instance.permissionCount),
  'pending_count': ?const AsString().toJson(instance.pendingCount),
};

_ProfileErrorsModel _$ProfileErrorsModelFromJson(Map<String, dynamic> json) =>
    _ProfileErrorsModel(
      errorCount: const AsString().fromJson(json['error_count']),
    );

Map<String, dynamic> _$ProfileErrorsModelToJson(_ProfileErrorsModel instance) =>
    <String, dynamic>{
      'error_count': ?const AsString().toJson(instance.errorCount),
    };

_ProfilePercentageModel _$ProfilePercentageModelFromJson(
  Map<String, dynamic> json,
) => _ProfilePercentageModel(
  finalPercentage: const AsString().fromJson(json['final_percentage']),
  finalGrade: const AsString().fromJson(json['final_grade']),
  mangerEvaluation: const AsString().fromJson(json['manger_evaluation']),
  errors: const AsString().fromJson(json['errors']),
  attend: const AsString().fromJson(json['attend']),
  productivity: const AsString().fromJson(json['productivity']),
);

Map<String, dynamic> _$ProfilePercentageModelToJson(
  _ProfilePercentageModel instance,
) => <String, dynamic>{
  'final_percentage': ?const AsString().toJson(instance.finalPercentage),
  'final_grade': ?const AsString().toJson(instance.finalGrade),
  'manger_evaluation': ?const AsString().toJson(instance.mangerEvaluation),
  'errors': ?const AsString().toJson(instance.errors),
  'attend': ?const AsString().toJson(instance.attend),
  'productivity': ?const AsString().toJson(instance.productivity),
};

_ProfileTeamPerformanceModel _$ProfileTeamPerformanceModelFromJson(
  Map<String, dynamic> json,
) => _ProfileTeamPerformanceModel(
  myPoints: const AsString().fromJson(json['my_points']),
  mySectionRank: const AsString().fromJson(json['my_section_rank']),
  sectionTotalRanked: const AsString().fromJson(json['section_total_ranked']),
);

Map<String, dynamic> _$ProfileTeamPerformanceModelToJson(
  _ProfileTeamPerformanceModel instance,
) => <String, dynamic>{
  'my_points': ?const AsString().toJson(instance.myPoints),
  'my_section_rank': ?const AsString().toJson(instance.mySectionRank),
  'section_total_ranked': ?const AsString().toJson(instance.sectionTotalRanked),
};
