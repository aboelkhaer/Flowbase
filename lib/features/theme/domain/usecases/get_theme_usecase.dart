import 'package:flowbase/exports.dart';

/// Returns whether dark mode is enabled.
class GetThemeUseCase implements BaseUseCase<NoParams, bool> {
  const GetThemeUseCase(this._repository);

  final ThemeRepository _repository;

  @override
  Future<Either<Failure, bool>> excute(NoParams input) =>
      _repository.isDarkMode();
}
