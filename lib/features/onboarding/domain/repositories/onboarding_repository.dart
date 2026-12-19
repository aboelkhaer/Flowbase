import 'package:flowbase/exports.dart';

abstract class OnboardingRepository {
  Future<Either<Failure, bool>> hasSeenOnboarding();

  Future<Either<Failure, Unit>> completeOnboarding();
}
