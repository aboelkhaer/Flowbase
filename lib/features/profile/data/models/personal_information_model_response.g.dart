// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_information_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PersonalInformationModelResponse _$PersonalInformationModelResponseFromJson(
  Map<String, dynamic> json,
) => _PersonalInformationModelResponse(
  personalData: json['personal_data'] == null
      ? null
      : PersonalDetailsModel.fromJson(
          json['personal_data'] as Map<String, dynamic>,
        ),
  education: json['education'] == null
      ? null
      : EducationModel.fromJson(json['education'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PersonalInformationModelResponseToJson(
  _PersonalInformationModelResponse instance,
) => <String, dynamic>{
  'personal_data': ?instance.personalData?.toJson(),
  'education': ?instance.education?.toJson(),
};

_PersonalDetailsModel _$PersonalDetailsModelFromJson(
  Map<String, dynamic> json,
) => _PersonalDetailsModel(
  name: const AsString().fromJson(json['name']),
  sectionName: const AsString().fromJson(json['section_name']),
  email: const AsString().fromJson(json['email']),
  birthday: const AsString().fromJson(json['birthday']),
  joinDate: const AsString().fromJson(json['join_date']),
  frontIdImage: const AsString().fromJson(json['front_id_image']),
  backIdImage: const AsString().fromJson(json['back_id_image']),
  profileImage: const AsString().fromJson(json['profile_image']),
  address: const AsString().fromJson(json['address']),
  phone: const AsString().fromJson(json['phone']),
  gender: const AsString().fromJson(json['gender']),
  status: const AsString().fromJson(json['status']),
);

Map<String, dynamic> _$PersonalDetailsModelToJson(
  _PersonalDetailsModel instance,
) => <String, dynamic>{
  'name': ?const AsString().toJson(instance.name),
  'section_name': ?const AsString().toJson(instance.sectionName),
  'email': ?const AsString().toJson(instance.email),
  'birthday': ?const AsString().toJson(instance.birthday),
  'join_date': ?const AsString().toJson(instance.joinDate),
  'front_id_image': ?const AsString().toJson(instance.frontIdImage),
  'back_id_image': ?const AsString().toJson(instance.backIdImage),
  'profile_image': ?const AsString().toJson(instance.profileImage),
  'address': ?const AsString().toJson(instance.address),
  'phone': ?const AsString().toJson(instance.phone),
  'gender': ?const AsString().toJson(instance.gender),
  'status': ?const AsString().toJson(instance.status),
};

_EducationModel _$EducationModelFromJson(Map<String, dynamic> json) =>
    _EducationModel(
      education: const AsString().fromJson(json['education']),
      university: const AsString().fromJson(json['university']),
    );

Map<String, dynamic> _$EducationModelToJson(_EducationModel instance) =>
    <String, dynamic>{
      'education': ?const AsString().toJson(instance.education),
      'university': ?const AsString().toJson(instance.university),
    };
