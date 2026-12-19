import 'package:flowbase/exports.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getHomeUseCase) : super(const HomeState.loading());

  final GetHomeUseCase _getHomeUseCase;

  /// [silent] keeps the current numbers on screen while reloading, and keeps
  /// them if the reload fails.
  Future<void> getHome({bool silent = false}) async {
    final hadData = state is HomeLoaded;
    if (!silent || !hadData) emit(const HomeState.loading());
    final result = await _getHomeUseCase.excute(const NoParams());
    if (isClosed) return;
    result.fold((failure) {
      if (silent && hadData) return;
      emit(HomeState.error(failure));
    }, (data) => emit(HomeState.loaded(data)));
  }
}
