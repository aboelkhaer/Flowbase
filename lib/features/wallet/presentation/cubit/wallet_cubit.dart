import 'package:flowbase/exports.dart';

class WalletCubit extends Cubit<WalletState> {
  WalletCubit(this._getWalletSummaryUseCase, this._getWalletDaysUseCase)
    : super(const WalletState.loading());

  final GetWalletSummaryUseCase _getWalletSummaryUseCase;
  final GetWalletDaysUseCase _getWalletDaysUseCase;

  Future<void> load({bool silent = false}) async {
    final hadData = state is WalletLoaded;
    if (!silent || !hadData) emit(const WalletState.loading());
    final (summary, days) = await (
      _getWalletSummaryUseCase.excute(const NoParams()),
      _getWalletDaysUseCase.excute(const NoParams()),
    ).wait;
    if (isClosed) return;
    summary.fold(
      (failure) {
        if (silent && hadData) return;
        emit(WalletState.error(failure));
      },
      (data) => emit(
        WalletState.loaded(data, days: days.fold((_) => null, (value) => value)),
      ),
    );
  }
}
