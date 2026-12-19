import 'package:flowbase/exports.dart';

/// Contract for every use case: takes [In] and returns [Out] or a [Failure].
abstract class BaseUseCase<In, Out> {
  Future<Either<Failure, Out>> excute(In input);
}

/// Input for use cases that need no parameters.
class NoParams {
  const NoParams();
}
