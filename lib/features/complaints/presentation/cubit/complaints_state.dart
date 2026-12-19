import 'package:flowbase/exports.dart';

part 'complaints_state.freezed.dart';

@freezed
sealed class ComplaintsState with _$ComplaintsState {
  const factory ComplaintsState.loading() = ComplaintsLoading;

  const factory ComplaintsState.error(Failure failure) = ComplaintsError;

  const factory ComplaintsState.loaded(List<ComplaintModel> complaints) =
      ComplaintsLoaded;
}
