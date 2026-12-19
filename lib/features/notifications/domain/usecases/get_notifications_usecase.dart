import 'package:flowbase/exports.dart';

/// Input is the page number, starting at 1.
class GetNotificationsUseCase
    implements BaseUseCase<int, NotificationsModelResponse> {
  const GetNotificationsUseCase(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<Either<Failure, NotificationsModelResponse>> excute(int input) =>
      _repository.getNotifications(input);
}
