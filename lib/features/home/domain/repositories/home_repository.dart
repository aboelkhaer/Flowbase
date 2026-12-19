import 'package:flowbase/exports.dart';

abstract class HomeRepository {
  Future<Either<Failure, HomeDataModel>> getHome();
}
