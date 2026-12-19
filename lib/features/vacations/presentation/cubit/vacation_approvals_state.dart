import 'package:flowbase/exports.dart';

part 'vacation_approvals_state.freezed.dart';

@freezed
sealed class VacationApprovalsState with _$VacationApprovalsState {
  const factory VacationApprovalsState.loading() = VacationApprovalsLoading;

  const factory VacationApprovalsState.error(Failure failure) =
      VacationApprovalsError;

  const factory VacationApprovalsState.loaded(
    AllRequestsModelResponse requests, {
    int? reviewingId,
    UiMessage? message,
  }) = VacationApprovalsLoaded;
}
