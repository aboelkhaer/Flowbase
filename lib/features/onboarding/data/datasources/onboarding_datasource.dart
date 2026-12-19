import 'package:flowbase/exports.dart';

abstract class OnboardingLocalDataSource {
  bool hasSeenOnboarding();

  Future<void> setHasSeenOnboarding(bool value);
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  const OnboardingLocalDataSourceImpl(this._appPreferences);

  final AppPreferences _appPreferences;

  @override
  bool hasSeenOnboarding() => _appPreferences.hasSeenOnboarding();

  @override
  Future<void> setHasSeenOnboarding(bool value) =>
      _appPreferences.setHasSeenOnboarding(value);
}
