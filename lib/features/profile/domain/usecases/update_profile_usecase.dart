import 'package:flowbase/exports.dart';

/// Fields for `POST /update-profile`. Everything is optional; empty values
/// are not sent so they can't wipe what the backend has.
class UpdateProfileParams {
  const UpdateProfileParams({
    this.name,
    this.email,
    this.phone,
    this.birthday,
    this.address,
    this.gender,
    this.status,
    this.education,
    this.university,
    this.profileImagePath,
    this.frontIdImagePath,
    this.backIdImagePath,
  });

  final String? name;
  final String? email;
  final String? phone;

  /// `Y-m-d`.
  final String? birthday;
  final String? address;
  final String? gender;
  final String? status;
  final String? education;
  final String? university;
  final String? profileImagePath;
  final String? frontIdImagePath;
  final String? backIdImagePath;

  /// Text fields keyed by their API name.
  Map<String, String> get fields => _withoutEmpty({
    'name': name,
    'email': email,
    'phone': phone,
    'birthday': birthday,
    'address': address,
    'gender': gender,
    'status': status,
    'education': education,
    'university': university,
  });

  /// Local file paths keyed by their API name.
  Map<String, String> get files => _withoutEmpty({
    'profile_image': profileImagePath,
    'front_id_image': frontIdImagePath,
    'back_id_image': backIdImagePath,
  });

  static Map<String, String> _withoutEmpty(Map<String, String?> values) => {
    for (final MapEntry(:key, :value) in values.entries)
      if (value != null && value.trim().isNotEmpty) key: value.trim(),
  };
}

class UpdateProfileUseCase implements BaseUseCase<UpdateProfileParams, String?> {
  const UpdateProfileUseCase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(UpdateProfileParams input) =>
      _repository.updateProfile(input);
}
