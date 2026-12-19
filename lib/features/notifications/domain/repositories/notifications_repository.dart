import 'package:flowbase/exports.dart';

abstract class NotificationsRepository {
  Future<Either<Failure, NotificationsModelResponse>> getNotifications(
    int page,
  );

  Future<Either<Failure, Unit>> markAllRead();

  Future<Either<Failure, Unit>> deleteNotification(String id);

  /// Deletes every notification of [userId].
  Future<Either<Failure, Unit>> deleteAllNotifications(int userId);
}
