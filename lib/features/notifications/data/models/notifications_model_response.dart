import 'package:flowbase/exports.dart';

part 'notifications_model_response.freezed.dart';
part 'notifications_model_response.g.dart';

/// `/notifications`: today's items plus a paginated list of older ones.
@freezed
abstract class NotificationsModelResponse with _$NotificationsModelResponse {
  const factory NotificationsModelResponse({
    @Default(<NotificationModel>[]) List<NotificationModel> today,
    NotificationsPageModel? recent,
    @AsInt() int? unreadNotifications,
  }) = _NotificationsModelResponse;

  factory NotificationsModelResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationsModelResponseFromJson(unwrapData(json));
}

@freezed
abstract class NotificationsPageModel with _$NotificationsPageModel {
  const factory NotificationsPageModel({
    @Default(<NotificationModel>[]) List<NotificationModel> data,
    @AsInt() int? currentPage,
    @AsInt() int? lastPage,
    @AsString() String? nextPageUrl,
    @AsInt() int? total,
  }) = _NotificationsPageModel;

  const NotificationsPageModel._();

  factory NotificationsPageModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationsPageModelFromJson(json);

  bool get hasMore {
    final current = currentPage;
    final last = lastPage;
    if (current != null && last != null) return current < last;
    return nextPageUrl != null;
  }
}

@freezed
abstract class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    @AsString() String? id,
    @AsBool() bool? read,

    /// vacation, issue, complain or task.
    @AsString() String? type,
    @AsString() String? title,
    @AsString() String? body,
    NotificationTaskModel? task,
    @AsString() String? createdAt,
    @AsString() String? userId,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);
}

@freezed
abstract class NotificationTaskModel with _$NotificationTaskModel {
  const factory NotificationTaskModel({
    @AsInt() int? id,
    @AsString() String? title,
    @AsString() String? dueDate,
  }) = _NotificationTaskModel;

  factory NotificationTaskModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationTaskModelFromJson(json);
}
