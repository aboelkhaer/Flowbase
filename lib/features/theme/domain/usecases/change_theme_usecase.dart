import 'package:flowbase/exports.dart';

/// Persists the dark mode preference; [input] is `true` for dark mode.
class ChangeThemeUseCase implements BaseUseCase<bool, Unit> {
  const ChangeThemeUseCase(this._repository);

  final ThemeRepository _repository;

  @override
  Future<Either<Failure, Unit>> excute(bool input) =>
      _repository.setDarkMode(input);
}
