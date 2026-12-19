import 'package:flowbase/exports.dart';

abstract class ThemeLocalDataSource {
  bool isDarkMode();

  Future<void> cacheDarkMode(bool isDarkMode);
}

class ThemeLocalDataSourceImpl implements ThemeLocalDataSource {
  const ThemeLocalDataSourceImpl(this._appPreferences);

  final AppPreferences _appPreferences;

  @override
  bool isDarkMode() => _appPreferences.isDarkMode();

  @override
  Future<void> cacheDarkMode(bool isDarkMode) =>
      _appPreferences.setDarkMode(isDarkMode);
}
