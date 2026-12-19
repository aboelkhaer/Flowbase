import 'package:flowbase/exports.dart';

abstract class ProfileRepository {
  Future<Either<Failure, UserProfileModelResponse>> getUserProfile();

  Future<Either<Failure, PersonalInformationModelResponse>>
  getPersonalInformation();

  /// Returns the backend confirmation message.
  Future<Either<Failure, String?>> updateProfile(UpdateProfileParams params);
}
