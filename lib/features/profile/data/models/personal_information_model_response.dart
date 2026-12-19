import 'package:flowbase/exports.dart';

part 'personal_information_model_response.freezed.dart';
part 'personal_information_model_response.g.dart';

/// `/personal-information`: the editable profile fields.
@freezed
abstract class PersonalInformationModelResponse
    with _$PersonalInformationModelResponse {
  const factory PersonalInformationModelResponse({
    PersonalDetailsModel? personalData,
    EducationModel? education,
  }) = _PersonalInformationModelResponse;

  factory PersonalInformationModelResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$PersonalInformationModelResponseFromJson(unwrapData(json));
}

@freezed
abstract class PersonalDetailsModel with _$PersonalDetailsModel {
  const factory PersonalDetailsModel({
    @AsString() String? name,
    @AsString() String? sectionName,
    @AsString() String? email,
    @AsString() String? birthday,
    @AsString() String? joinDate,
    @AsString() String? frontIdImage,
    @AsString() String? backIdImage,
    @AsString() String? profileImage,
    @AsString() String? address,
    @AsString() String? phone,

    /// `male`, `female` or `other`.
    @AsString() String? gender,

    /// Marital status: `single` or `married`.
    @AsString() String? status,
  }) = _PersonalDetailsModel;

  factory PersonalDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$PersonalDetailsModelFromJson(json);
}

@freezed
abstract class EducationModel with _$EducationModel {
  const factory EducationModel({
    @AsString() String? education,
    @AsString() String? university,
  }) = _EducationModel;

  factory EducationModel.fromJson(Map<String, dynamic> json) =>
      _$EducationModelFromJson(json);
}
