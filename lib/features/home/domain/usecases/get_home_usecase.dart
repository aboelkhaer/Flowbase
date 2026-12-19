import 'package:flowbase/exports.dart';

class GetHomeUseCase implements BaseUseCase<NoParams, HomeDataModel> {
  const GetHomeUseCase(this._repository);

  final HomeRepository _repository;

  @override
  Future<Either<Failure, HomeDataModel>> excute(NoParams input) =>
      _repository.getHome();
}
