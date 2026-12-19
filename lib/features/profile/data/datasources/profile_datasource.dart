import 'package:flowbase/exports.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModelResponse> getUserProfile();

  Future<PersonalInformationModelResponse> getPersonalInformation();

  Future<MessageModelResponse> updateProfile(UpdateProfileParams params);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  const ProfileRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<UserProfileModelResponse> getUserProfile() =>
      _apiServices.getUserProfile();

  @override
  Future<PersonalInformationModelResponse> getPersonalInformation() =>
      _apiServices.getPersonalInformation();

  @override
  Future<MessageModelResponse> updateProfile(
    UpdateProfileParams params,
  ) async {
    final formData = FormData.fromMap({
      ...params.fields,
      for (final MapEntry(key: field, value: path) in params.files.entries)
        field: await MultipartFile.fromFile(
          path,
          filename: path.split(RegExp(r'[/\\]')).last,
        ),
    });
    return _apiServices.updateProfile(formData);
  }
}
