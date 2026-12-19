import 'package:flowbase/exports.dart';

abstract class ThemeRepository {
  Future<Either<Failure, bool>> isDarkMode();

  Future<Either<Failure, Unit>> setDarkMode(bool isDarkMode);
}
