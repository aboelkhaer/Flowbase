import 'package:flowbase/exports.dart';

/// Input is the signed-in user's id.
class DeleteAllNotificationsUseCase implements BaseUseCase<int, Unit> {
  const DeleteAllNotificationsUseCase(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<Either<Failure, Unit>> excute(int input) =>
      _repository.deleteAllNotifications(input);
}
