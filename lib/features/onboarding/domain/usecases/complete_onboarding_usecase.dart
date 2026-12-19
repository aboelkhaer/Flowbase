import 'package:flowbase/exports.dart';

class CompleteOnboardingUseCase implements BaseUseCase<NoParams, Unit> {
  const CompleteOnboardingUseCase(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<Either<Failure, Unit>> excute(NoParams params) =>
      _repository.completeOnboarding();
}
