import 'package:flowbase/exports.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  const NotificationsRepositoryImpl(this._remoteDataSource, this._networkInfo);

  final NotificationsRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, NotificationsModelResponse>> getNotifications(
    int page,
  ) => guardRemoteCall(
    _networkInfo,
    () => _remoteDataSource.getNotifications(page),
  );

  @override
  Future<Either<Failure, Unit>> markAllRead() =>
      guardRemoteCall(_networkInfo, () async {
        await _remoteDataSource.markAllRead();
        return unit;
      });

  @override
  Future<Either<Failure, Unit>> deleteNotification(String id) =>
      guardRemoteCall(_networkInfo, () async {
        await _remoteDataSource.deleteNotification(id);
        return unit;
      });

  @override
  Future<Either<Failure, Unit>> deleteAllNotifications(int userId) =>
      guardRemoteCall(_networkInfo, () async {
        await _remoteDataSource.deleteAllNotifications(userId);
        return unit;
      });
}
