// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationsModelResponse _$NotificationsModelResponseFromJson(
  Map<String, dynamic> json,
) => _NotificationsModelResponse(
  today:
      (json['today'] as List<dynamic>?)
          ?.map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <NotificationModel>[],
  recent: json['recent'] == null
      ? null
      : NotificationsPageModel.fromJson(json['recent'] as Map<String, dynamic>),
  unreadNotifications: const AsInt().fromJson(json['unread_notifications']),
);

Map<String, dynamic> _$NotificationsModelResponseToJson(
  _NotificationsModelResponse instance,
) => <String, dynamic>{
  'today': instance.today.map((e) => e.toJson()).toList(),
  'recent': ?instance.recent?.toJson(),
  'unread_notifications': ?const AsInt().toJson(instance.unreadNotifications),
};

_NotificationsPageModel _$NotificationsPageModelFromJson(
  Map<String, dynamic> json,
) => _NotificationsPageModel(
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <NotificationModel>[],
  currentPage: const AsInt().fromJson(json['current_page']),
  lastPage: const AsInt().fromJson(json['last_page']),
  nextPageUrl: const AsString().fromJson(json['next_page_url']),
  total: const AsInt().fromJson(json['total']),
);

Map<String, dynamic> _$NotificationsPageModelToJson(
  _NotificationsPageModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'current_page': ?const AsInt().toJson(instance.currentPage),
  'last_page': ?const AsInt().toJson(instance.lastPage),
  'next_page_url': ?const AsString().toJson(instance.nextPageUrl),
  'total': ?const AsInt().toJson(instance.total),
};

_NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    _NotificationModel(
      id: const AsString().fromJson(json['id']),
      read: const AsBool().fromJson(json['read']),
      type: const AsString().fromJson(json['type']),
      title: const AsString().fromJson(json['title']),
      body: const AsString().fromJson(json['body']),
      task: json['task'] == null
          ? null
          : NotificationTaskModel.fromJson(
              json['task'] as Map<String, dynamic>,
            ),
      createdAt: const AsString().fromJson(json['created_at']),
      userId: const AsString().fromJson(json['user_id']),
    );

Map<String, dynamic> _$NotificationModelToJson(_NotificationModel instance) =>
    <String, dynamic>{
      'id': ?const AsString().toJson(instance.id),
      'read': ?const AsBool().toJson(instance.read),
      'type': ?const AsString().toJson(instance.type),
      'title': ?const AsString().toJson(instance.title),
      'body': ?const AsString().toJson(instance.body),
      'task': ?instance.task?.toJson(),
      'created_at': ?const AsString().toJson(instance.createdAt),
      'user_id': ?const AsString().toJson(instance.userId),
    };

_NotificationTaskModel _$NotificationTaskModelFromJson(
  Map<String, dynamic> json,
) => _NotificationTaskModel(
  id: const AsInt().fromJson(json['id']),
  title: const AsString().fromJson(json['title']),
  dueDate: const AsString().fromJson(json['due_date']),
);

Map<String, dynamic> _$NotificationTaskModelToJson(
  _NotificationTaskModel instance,
) => <String, dynamic>{
  'id': ?const AsInt().toJson(instance.id),
  'title': ?const AsString().toJson(instance.title),
  'due_date': ?const AsString().toJson(instance.dueDate),
};
