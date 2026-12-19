import 'package:flowbase/exports.dart';

/// App-wide theme state, provided above `MaterialApp`.
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit(this._getThemeUseCase, this._changeThemeUseCase)
    : super(const ThemeState());

  final GetThemeUseCase _getThemeUseCase;
  final ChangeThemeUseCase _changeThemeUseCase;

  Future<void> loadTheme() async {
    final result = await _getThemeUseCase.excute(const NoParams());
    if (isClosed) return;
    result.fold(
      (_) {},
      (isDarkMode) => emit(state.copyWith(isDarkMode: isDarkMode)),
    );
  }

  /// Applies the theme immediately and rolls back if it can't be persisted.
  Future<void> changeTheme(bool isDarkMode) async {
    final previousState = state;
    emit(state.copyWith(isDarkMode: isDarkMode));
    final result = await _changeThemeUseCase.excute(isDarkMode);
    if (isClosed) return;
    result.fold((_) => emit(previousState), (_) {});
  }
}
