import 'package:flowbase/exports.dart';

abstract class FitExpertRepository {
  Future<Either<Failure, SyncProgramsModelResponse>> syncPrograms();
}
