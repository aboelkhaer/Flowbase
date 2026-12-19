import 'package:flowbase/exports.dart';

part 'wallet_state.freezed.dart';

@freezed
sealed class WalletState with _$WalletState {
  const factory WalletState.loading() = WalletLoading;

  const factory WalletState.error(Failure failure) = WalletError;

  /// [days] is null when the daily breakdown failed; the summary still shows.
  const factory WalletState.loaded(
    UserWalletModelResponse summary, {
    WalletDaysModelResponse? days,
  }) = WalletLoaded;
}
