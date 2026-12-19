import 'package:flowbase/exports.dart';

class GetPersonalInformationUseCase
    implements BaseUseCase<NoParams, PersonalInformationModelResponse> {
  const GetPersonalInformationUseCase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Either<Failure, PersonalInformationModelResponse>> excute(
    NoParams input,
  ) => _repository.getPersonalInformation();
}
