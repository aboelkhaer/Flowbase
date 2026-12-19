import 'package:flowbase/exports.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  const ThemeRepositoryImpl(this._localDataSource);

  final ThemeLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, bool>> isDarkMode() async {
    try {
      return Right(_localDataSource.isDarkMode());
    } catch (_) {
      return Left(DataSource.cacheError.getFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> setDarkMode(bool isDarkMode) async {
    try {
      await _localDataSource.cacheDarkMode(isDarkMode);
      return const Right(unit);
    } catch (_) {
      return Left(DataSource.cacheError.getFailure());
    }
  }
}
