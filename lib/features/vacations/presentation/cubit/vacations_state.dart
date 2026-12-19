import 'package:flowbase/exports.dart';

part 'vacations_state.freezed.dart';

@freezed
sealed class VacationsState with _$VacationsState {
  const factory VacationsState.loading() = VacationsLoading;

  const factory VacationsState.error(Failure failure) = VacationsError;

  /// [balance] is null when it failed to load; the requests still show.
  const factory VacationsState.loaded({
    required VacationsModelResponse vacations,
    VacationBalanceModel? balance,
    int? deletingId,
    @Default(false) bool isAcknowledging,
    UiMessage? message,
  }) = VacationsLoaded;
}
