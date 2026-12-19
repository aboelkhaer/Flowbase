import 'package:flowbase/exports.dart';

part 'notifications_state.freezed.dart';

@freezed
sealed class NotificationsState with _$NotificationsState {
  const factory NotificationsState.loading() = NotificationsLoading;

  const factory NotificationsState.error(Failure failure) = NotificationsError;

  /// [actionError] is set once, on the state emitted when a delete fails.
  const factory NotificationsState.loaded({
    required List<NotificationModel> today,
    required List<NotificationModel> earlier,
    @Default(1) int page,
    @Default(false) bool hasMore,
    @Default(false) bool isLoadingMore,
    String? actionError,
  }) = NotificationsLoaded;
}
