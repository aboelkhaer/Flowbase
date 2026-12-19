import 'package:flowbase/exports.dart';

class GetUserProfileUseCase
    implements BaseUseCase<NoParams, UserProfileModelResponse> {
  const GetUserProfileUseCase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Either<Failure, UserProfileModelResponse>> excute(NoParams input) =>
      _repository.getUserProfile();
}
