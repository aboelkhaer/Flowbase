import 'package:flowbase/exports.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remoteDataSource, this._networkInfo);

  final ProfileRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, UserProfileModelResponse>> getUserProfile() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.getUserProfile);

  @override
  Future<Either<Failure, PersonalInformationModelResponse>>
  getPersonalInformation() =>
      guardRemoteCall(_networkInfo, _remoteDataSource.getPersonalInformation);

  @override
  Future<Either<Failure, String?>> updateProfile(UpdateProfileParams params) =>
      guardRemoteCall(
        _networkInfo,
        () async => (await _remoteDataSource.updateProfile(params)).message,
      );
}
