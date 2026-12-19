import 'package:flowbase/exports.dart';

part 'complaints_review_state.freezed.dart';

@freezed
sealed class ComplaintsReviewState with _$ComplaintsReviewState {
  const factory ComplaintsReviewState.loading() = ComplaintsReviewLoading;

  const factory ComplaintsReviewState.error(Failure failure) =
      ComplaintsReviewError;

  const factory ComplaintsReviewState.loaded(
    AllComplaintsModelResponse complaints,
  ) = ComplaintsReviewLoaded;
}
