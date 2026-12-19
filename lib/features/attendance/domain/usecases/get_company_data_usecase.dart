import 'package:flowbase/exports.dart';

class GetCompanyDataUseCase implements BaseUseCase<NoParams, CompanyDataModel> {
  const GetCompanyDataUseCase(this._repository);

  final AttendanceRepository _repository;

  @override
  Future<Either<Failure, CompanyDataModel>> excute(NoParams input) =>
      _repository.getCompanyData();
}
