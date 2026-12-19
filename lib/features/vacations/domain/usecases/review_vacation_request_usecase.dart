import 'package:flowbase/exports.dart';

class ReviewVacationRequestParams {
  const ReviewVacationRequestParams({required this.id, required this.accept});

  final int id;
  final bool accept;
}

class ReviewVacationRequestUseCase
    implements BaseUseCase<ReviewVacationRequestParams, String?> {
  const ReviewVacationRequestUseCase(this._repository);

  final VacationsRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(ReviewVacationRequestParams input) =>
      _repository.updateRequestStatus(
        id: input.id,
        status: input.accept ? RequestStatus.accepted : RequestStatus.rejected,
      );
}
