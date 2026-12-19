import 'package:flowbase/exports.dart';

class MarkNotificationsReadUseCase implements BaseUseCase<NoParams, Unit> {
  const MarkNotificationsReadUseCase(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<Either<Failure, Unit>> excute(NoParams input) =>
      _repository.markAllRead();
}
