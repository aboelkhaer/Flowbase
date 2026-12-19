import 'package:flowbase/exports.dart';

class HasSeenOnboardingUseCase implements BaseUseCase<NoParams, bool> {
  const HasSeenOnboardingUseCase(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<Either<Failure, bool>> excute(NoParams params) =>
      _repository.hasSeenOnboarding();
}
