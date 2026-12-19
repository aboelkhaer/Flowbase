import 'package:flowbase/exports.dart';

abstract class NotificationsRemoteDataSource {
  Future<NotificationsModelResponse> getNotifications(int page);

  Future<MessageModelResponse> markAllRead();

  Future<MessageModelResponse> deleteNotification(String id);

  Future<MessageModelResponse> deleteAllNotifications(int userId);
}

class NotificationsRemoteDataSourceImpl
    implements NotificationsRemoteDataSource {
  const NotificationsRemoteDataSourceImpl(this._apiServices);

  final ApiServices _apiServices;

  @override
  Future<NotificationsModelResponse> getNotifications(int page) =>
      _apiServices.getNotifications(page);

  @override
  Future<MessageModelResponse> markAllRead() =>
      _apiServices.readNotifications();

  @override
  Future<MessageModelResponse> deleteNotification(String id) =>
      _apiServices.deleteNotification(id);

  @override
  Future<MessageModelResponse> deleteAllNotifications(int userId) =>
      _apiServices.deleteUserNotifications(userId);
}
