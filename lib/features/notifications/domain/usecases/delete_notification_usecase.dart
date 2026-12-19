import 'package:flowbase/exports.dart';

class DeleteNotificationUseCase implements BaseUseCase<String, Unit> {
  const DeleteNotificationUseCase(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<Either<Failure, Unit>> excute(String input) =>
      _repository.deleteNotification(input);
}
