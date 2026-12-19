import 'package:flowbase/exports.dart';

part 'theme_state.freezed.dart';

@freezed
abstract class ThemeState with _$ThemeState {
  const factory ThemeState({@Default(false) bool isDarkMode}) = _ThemeState;

  const ThemeState._();

  ThemeMode get themeMode => isDarkMode ? ThemeMode.dark : ThemeMode.light;
}
