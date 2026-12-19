// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationsModelResponse implements DiagnosticableTreeMixin {

 List<NotificationModel> get today; NotificationsPageModel? get recent;@AsInt() int? get unreadNotifications;
/// Create a copy of NotificationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsModelResponseCopyWith<NotificationsModelResponse> get copyWith => _$NotificationsModelResponseCopyWithImpl<NotificationsModelResponse>(this as NotificationsModelResponse, _$identity);

  /// Serializes this NotificationsModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as NotificationsModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'NotificationsModelResponse'))
    ..add(DiagnosticsProperty('today', _this.today))..add(DiagnosticsProperty('recent', _this.recent))..add(DiagnosticsProperty('unreadNotifications', _this.unreadNotifications));
}

@override
bool operator ==(Object other) {
  final _this = this as NotificationsModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsModelResponse&&const DeepCollectionEquality().equals(other.today, _this.today)&&(identical(other.recent, _this.recent) || other.recent == _this.recent)&&(identical(other.unreadNotifications, _this.unreadNotifications) || other.unreadNotifications == _this.unreadNotifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationsModelResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.today),_this.recent,_this.unreadNotifications);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as NotificationsModelResponse;
  return 'NotificationsModelResponse(today: ${_this.today}, recent: ${_this.recent}, unreadNotifications: ${_this.unreadNotifications})';
}


}

/// @nodoc
abstract mixin class $NotificationsModelResponseCopyWith<$Res>  {
  factory $NotificationsModelResponseCopyWith(NotificationsModelResponse value, $Res Function(NotificationsModelResponse) _then) = _$NotificationsModelResponseCopyWithImpl;
@useResult
$Res call({
 List<NotificationModel> today, NotificationsPageModel? recent,@AsInt() int? unreadNotifications
});


$NotificationsPageModelCopyWith<$Res>? get recent;

}
/// @nodoc
class _$NotificationsModelResponseCopyWithImpl<$Res>
    implements $NotificationsModelResponseCopyWith<$Res> {
  _$NotificationsModelResponseCopyWithImpl(this._self, this._then);

  final NotificationsModelResponse _self;
  final $Res Function(NotificationsModelResponse) _then;

/// Create a copy of NotificationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? recent = freezed,Object? unreadNotifications = freezed,}) {
  return _then(NotificationsModelResponse(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as List<NotificationModel>,recent: freezed == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as NotificationsPageModel?,unreadNotifications: freezed == unreadNotifications ? _self.unreadNotifications : unreadNotifications // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of NotificationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationsPageModelCopyWith<$Res>? get recent {
    if (_self.recent == null) {
    return null;
  }

  return $NotificationsPageModelCopyWith<$Res>(_self.recent!, (value) {
    return _then(_self.copyWith(recent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationsModelResponse].
extension NotificationsModelResponsePatterns on NotificationsModelResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationsModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationsModelResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationsModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _NotificationsModelResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationsModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationsModelResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NotificationModel> today,  NotificationsPageModel? recent, @AsInt()  int? unreadNotifications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationsModelResponse() when $default != null:
return $default(_that.today,_that.recent,_that.unreadNotifications);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NotificationModel> today,  NotificationsPageModel? recent, @AsInt()  int? unreadNotifications)  $default,) {final _that = this;
switch (_that) {
case _NotificationsModelResponse():
return $default(_that.today,_that.recent,_that.unreadNotifications);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NotificationModel> today,  NotificationsPageModel? recent, @AsInt()  int? unreadNotifications)?  $default,) {final _that = this;
switch (_that) {
case _NotificationsModelResponse() when $default != null:
return $default(_that.today,_that.recent,_that.unreadNotifications);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationsModelResponse with DiagnosticableTreeMixin implements NotificationsModelResponse {
  const _NotificationsModelResponse({ List<NotificationModel> today = const <NotificationModel>[], this.recent, @AsInt() this.unreadNotifications}): _today = today;
  factory _NotificationsModelResponse.fromJson(Map<String, dynamic> json) => _$NotificationsModelResponseFromJson(json);

 final  List<NotificationModel> _today;
@override@JsonKey() List<NotificationModel> get today {
  if (_today is EqualUnmodifiableListView) return _today;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_today);
}

@override final  NotificationsPageModel? recent;
@override@AsInt() final  int? unreadNotifications;

/// Create a copy of NotificationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsModelResponseCopyWith<_NotificationsModelResponse> get copyWith => __$NotificationsModelResponseCopyWithImpl<_NotificationsModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationsModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotificationsModelResponse'))
    ..add(DiagnosticsProperty('today', today))..add(DiagnosticsProperty('recent', recent))..add(DiagnosticsProperty('unreadNotifications', unreadNotifications));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsModelResponse&&const DeepCollectionEquality().equals(other.today, _today)&&(identical(other.recent, recent) || other.recent == recent)&&(identical(other.unreadNotifications, unreadNotifications) || other.unreadNotifications == unreadNotifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_today),recent,unreadNotifications);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotificationsModelResponse(today: $today, recent: $recent, unreadNotifications: $unreadNotifications)';
}


}

/// @nodoc
abstract mixin class _$NotificationsModelResponseCopyWith<$Res> implements $NotificationsModelResponseCopyWith<$Res> {
  factory _$NotificationsModelResponseCopyWith(_NotificationsModelResponse value, $Res Function(_NotificationsModelResponse) _then) = __$NotificationsModelResponseCopyWithImpl;
@override @useResult
$Res call({
 List<NotificationModel> today, NotificationsPageModel? recent,@AsInt() int? unreadNotifications
});


@override $NotificationsPageModelCopyWith<$Res>? get recent;

}
/// @nodoc
class __$NotificationsModelResponseCopyWithImpl<$Res>
    implements _$NotificationsModelResponseCopyWith<$Res> {
  __$NotificationsModelResponseCopyWithImpl(this._self, this._then);

  final _NotificationsModelResponse _self;
  final $Res Function(_NotificationsModelResponse) _then;

/// Create a copy of NotificationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? recent = freezed,Object? unreadNotifications = freezed,}) {
  return _then(_NotificationsModelResponse(
today: null == today ? _self._today : today // ignore: cast_nullable_to_non_nullable
as List<NotificationModel>,recent: freezed == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as NotificationsPageModel?,unreadNotifications: freezed == unreadNotifications ? _self.unreadNotifications : unreadNotifications // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of NotificationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationsPageModelCopyWith<$Res>? get recent {
    if (_self.recent == null) {
    return null;
  }

  return $NotificationsPageModelCopyWith<$Res>(_self.recent!, (value) {
    return _then(_self.copyWith(recent: value));
  });
}
}


/// @nodoc
mixin _$NotificationsPageModel implements DiagnosticableTreeMixin {

 List<NotificationModel> get data;@AsInt() int? get currentPage;@AsInt() int? get lastPage;@AsString() String? get nextPageUrl;@AsInt() int? get total;
/// Create a copy of NotificationsPageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsPageModelCopyWith<NotificationsPageModel> get copyWith => _$NotificationsPageModelCopyWithImpl<NotificationsPageModel>(this as NotificationsPageModel, _$identity);

  /// Serializes this NotificationsPageModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as NotificationsPageModel;
  properties
    ..add(DiagnosticsProperty('type', 'NotificationsPageModel'))
    ..add(DiagnosticsProperty('data', _this.data))..add(DiagnosticsProperty('currentPage', _this.currentPage))..add(DiagnosticsProperty('lastPage', _this.lastPage))..add(DiagnosticsProperty('nextPageUrl', _this.nextPageUrl))..add(DiagnosticsProperty('total', _this.total));
}

@override
bool operator ==(Object other) {
  final _this = this as NotificationsPageModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsPageModel&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&(identical(other.nextPageUrl, _this.nextPageUrl) || other.nextPageUrl == _this.nextPageUrl)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationsPageModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.data),_this.currentPage,_this.lastPage,_this.nextPageUrl,_this.total);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as NotificationsPageModel;
  return 'NotificationsPageModel(data: ${_this.data}, currentPage: ${_this.currentPage}, lastPage: ${_this.lastPage}, nextPageUrl: ${_this.nextPageUrl}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $NotificationsPageModelCopyWith<$Res>  {
  factory $NotificationsPageModelCopyWith(NotificationsPageModel value, $Res Function(NotificationsPageModel) _then) = _$NotificationsPageModelCopyWithImpl;
@useResult
$Res call({
 List<NotificationModel> data,@AsInt() int? currentPage,@AsInt() int? lastPage,@AsString() String? nextPageUrl,@AsInt() int? total
});




}
/// @nodoc
class _$NotificationsPageModelCopyWithImpl<$Res>
    implements $NotificationsPageModelCopyWith<$Res> {
  _$NotificationsPageModelCopyWithImpl(this._self, this._then);

  final NotificationsPageModel _self;
  final $Res Function(NotificationsPageModel) _then;

/// Create a copy of NotificationsPageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? currentPage = freezed,Object? lastPage = freezed,Object? nextPageUrl = freezed,Object? total = freezed,}) {
  return _then(NotificationsPageModel(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<NotificationModel>,currentPage: freezed == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int?,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,nextPageUrl: freezed == nextPageUrl ? _self.nextPageUrl : nextPageUrl // ignore: cast_nullable_to_non_nullable
as String?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationsPageModel].
extension NotificationsPageModelPatterns on NotificationsPageModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationsPageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationsPageModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationsPageModel value)  $default,){
final _that = this;
switch (_that) {
case _NotificationsPageModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationsPageModel value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationsPageModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NotificationModel> data, @AsInt()  int? currentPage, @AsInt()  int? lastPage, @AsString()  String? nextPageUrl, @AsInt()  int? total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationsPageModel() when $default != null:
return $default(_that.data,_that.currentPage,_that.lastPage,_that.nextPageUrl,_that.total);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NotificationModel> data, @AsInt()  int? currentPage, @AsInt()  int? lastPage, @AsString()  String? nextPageUrl, @AsInt()  int? total)  $default,) {final _that = this;
switch (_that) {
case _NotificationsPageModel():
return $default(_that.data,_that.currentPage,_that.lastPage,_that.nextPageUrl,_that.total);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NotificationModel> data, @AsInt()  int? currentPage, @AsInt()  int? lastPage, @AsString()  String? nextPageUrl, @AsInt()  int? total)?  $default,) {final _that = this;
switch (_that) {
case _NotificationsPageModel() when $default != null:
return $default(_that.data,_that.currentPage,_that.lastPage,_that.nextPageUrl,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationsPageModel extends NotificationsPageModel with DiagnosticableTreeMixin {
  const _NotificationsPageModel({ List<NotificationModel> data = const <NotificationModel>[], @AsInt() this.currentPage, @AsInt() this.lastPage, @AsString() this.nextPageUrl, @AsInt() this.total}): _data = data,super._();
  factory _NotificationsPageModel.fromJson(Map<String, dynamic> json) => _$NotificationsPageModelFromJson(json);

 final  List<NotificationModel> _data;
@override@JsonKey() List<NotificationModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override@AsInt() final  int? currentPage;
@override@AsInt() final  int? lastPage;
@override@AsString() final  String? nextPageUrl;
@override@AsInt() final  int? total;

/// Create a copy of NotificationsPageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsPageModelCopyWith<_NotificationsPageModel> get copyWith => __$NotificationsPageModelCopyWithImpl<_NotificationsPageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationsPageModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotificationsPageModel'))
    ..add(DiagnosticsProperty('data', data))..add(DiagnosticsProperty('currentPage', currentPage))..add(DiagnosticsProperty('lastPage', lastPage))..add(DiagnosticsProperty('nextPageUrl', nextPageUrl))..add(DiagnosticsProperty('total', total));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsPageModel&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.nextPageUrl, nextPageUrl) || other.nextPageUrl == nextPageUrl)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),currentPage,lastPage,nextPageUrl,total);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotificationsPageModel(data: $data, currentPage: $currentPage, lastPage: $lastPage, nextPageUrl: $nextPageUrl, total: $total)';
}


}

/// @nodoc
abstract mixin class _$NotificationsPageModelCopyWith<$Res> implements $NotificationsPageModelCopyWith<$Res> {
  factory _$NotificationsPageModelCopyWith(_NotificationsPageModel value, $Res Function(_NotificationsPageModel) _then) = __$NotificationsPageModelCopyWithImpl;
@override @useResult
$Res call({
 List<NotificationModel> data,@AsInt() int? currentPage,@AsInt() int? lastPage,@AsString() String? nextPageUrl,@AsInt() int? total
});




}
/// @nodoc
class __$NotificationsPageModelCopyWithImpl<$Res>
    implements _$NotificationsPageModelCopyWith<$Res> {
  __$NotificationsPageModelCopyWithImpl(this._self, this._then);

  final _NotificationsPageModel _self;
  final $Res Function(_NotificationsPageModel) _then;

/// Create a copy of NotificationsPageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? currentPage = freezed,Object? lastPage = freezed,Object? nextPageUrl = freezed,Object? total = freezed,}) {
  return _then(_NotificationsPageModel(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<NotificationModel>,currentPage: freezed == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int?,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,nextPageUrl: freezed == nextPageUrl ? _self.nextPageUrl : nextPageUrl // ignore: cast_nullable_to_non_nullable
as String?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$NotificationModel implements DiagnosticableTreeMixin {

@AsString() String? get id;@AsBool() bool? get read;/// vacation, issue, complain or task.
@AsString() String? get type;@AsString() String? get title;@AsString() String? get body; NotificationTaskModel? get task;@AsString() String? get createdAt;@AsString() String? get userId;
/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationModelCopyWith<NotificationModel> get copyWith => _$NotificationModelCopyWithImpl<NotificationModel>(this as NotificationModel, _$identity);

  /// Serializes this NotificationModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as NotificationModel;
  properties
    ..add(DiagnosticsProperty('type', 'NotificationModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('read', _this.read))..add(DiagnosticsProperty('type', _this.type))..add(DiagnosticsProperty('title', _this.title))..add(DiagnosticsProperty('body', _this.body))..add(DiagnosticsProperty('task', _this.task))..add(DiagnosticsProperty('createdAt', _this.createdAt))..add(DiagnosticsProperty('userId', _this.userId));
}

@override
bool operator ==(Object other) {
  final _this = this as NotificationModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.task, _this.task) || other.task == _this.task)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.userId, _this.userId) || other.userId == _this.userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationModel;
  return Object.hash(runtimeType,_this.id,_this.read,_this.type,_this.title,_this.body,_this.task,_this.createdAt,_this.userId);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as NotificationModel;
  return 'NotificationModel(id: ${_this.id}, read: ${_this.read}, type: ${_this.type}, title: ${_this.title}, body: ${_this.body}, task: ${_this.task}, createdAt: ${_this.createdAt}, userId: ${_this.userId})';
}


}

/// @nodoc
abstract mixin class $NotificationModelCopyWith<$Res>  {
  factory $NotificationModelCopyWith(NotificationModel value, $Res Function(NotificationModel) _then) = _$NotificationModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? id,@AsBool() bool? read,@AsString() String? type,@AsString() String? title,@AsString() String? body, NotificationTaskModel? task,@AsString() String? createdAt,@AsString() String? userId
});


$NotificationTaskModelCopyWith<$Res>? get task;

}
/// @nodoc
class _$NotificationModelCopyWithImpl<$Res>
    implements $NotificationModelCopyWith<$Res> {
  _$NotificationModelCopyWithImpl(this._self, this._then);

  final NotificationModel _self;
  final $Res Function(NotificationModel) _then;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? read = freezed,Object? type = freezed,Object? title = freezed,Object? body = freezed,Object? task = freezed,Object? createdAt = freezed,Object? userId = freezed,}) {
  return _then(NotificationModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,read: freezed == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,task: freezed == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as NotificationTaskModel?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationTaskModelCopyWith<$Res>? get task {
    if (_self.task == null) {
    return null;
  }

  return $NotificationTaskModelCopyWith<$Res>(_self.task!, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationModel].
extension NotificationModelPatterns on NotificationModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationModel value)  $default,){
final _that = this;
switch (_that) {
case _NotificationModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationModel value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? id, @AsBool()  bool? read, @AsString()  String? type, @AsString()  String? title, @AsString()  String? body,  NotificationTaskModel? task, @AsString()  String? createdAt, @AsString()  String? userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
return $default(_that.id,_that.read,_that.type,_that.title,_that.body,_that.task,_that.createdAt,_that.userId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? id, @AsBool()  bool? read, @AsString()  String? type, @AsString()  String? title, @AsString()  String? body,  NotificationTaskModel? task, @AsString()  String? createdAt, @AsString()  String? userId)  $default,) {final _that = this;
switch (_that) {
case _NotificationModel():
return $default(_that.id,_that.read,_that.type,_that.title,_that.body,_that.task,_that.createdAt,_that.userId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? id, @AsBool()  bool? read, @AsString()  String? type, @AsString()  String? title, @AsString()  String? body,  NotificationTaskModel? task, @AsString()  String? createdAt, @AsString()  String? userId)?  $default,) {final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
return $default(_that.id,_that.read,_that.type,_that.title,_that.body,_that.task,_that.createdAt,_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationModel with DiagnosticableTreeMixin implements NotificationModel {
  const _NotificationModel({@AsString() this.id, @AsBool() this.read, @AsString() this.type, @AsString() this.title, @AsString() this.body, this.task, @AsString() this.createdAt, @AsString() this.userId});
  factory _NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);

@override@AsString() final  String? id;
@override@AsBool() final  bool? read;
/// vacation, issue, complain or task.
@override@AsString() final  String? type;
@override@AsString() final  String? title;
@override@AsString() final  String? body;
@override final  NotificationTaskModel? task;
@override@AsString() final  String? createdAt;
@override@AsString() final  String? userId;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationModelCopyWith<_NotificationModel> get copyWith => __$NotificationModelCopyWithImpl<_NotificationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotificationModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('read', read))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('title', title))..add(DiagnosticsProperty('body', body))..add(DiagnosticsProperty('task', task))..add(DiagnosticsProperty('createdAt', createdAt))..add(DiagnosticsProperty('userId', userId));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.read, read) || other.read == read)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.task, task) || other.task == task)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,read,type,title,body,task,createdAt,userId);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotificationModel(id: $id, read: $read, type: $type, title: $title, body: $body, task: $task, createdAt: $createdAt, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$NotificationModelCopyWith<$Res> implements $NotificationModelCopyWith<$Res> {
  factory _$NotificationModelCopyWith(_NotificationModel value, $Res Function(_NotificationModel) _then) = __$NotificationModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? id,@AsBool() bool? read,@AsString() String? type,@AsString() String? title,@AsString() String? body, NotificationTaskModel? task,@AsString() String? createdAt,@AsString() String? userId
});


@override $NotificationTaskModelCopyWith<$Res>? get task;

}
/// @nodoc
class __$NotificationModelCopyWithImpl<$Res>
    implements _$NotificationModelCopyWith<$Res> {
  __$NotificationModelCopyWithImpl(this._self, this._then);

  final _NotificationModel _self;
  final $Res Function(_NotificationModel) _then;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? read = freezed,Object? type = freezed,Object? title = freezed,Object? body = freezed,Object? task = freezed,Object? createdAt = freezed,Object? userId = freezed,}) {
  return _then(_NotificationModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,read: freezed == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,task: freezed == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as NotificationTaskModel?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationTaskModelCopyWith<$Res>? get task {
    if (_self.task == null) {
    return null;
  }

  return $NotificationTaskModelCopyWith<$Res>(_self.task!, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}


/// @nodoc
mixin _$NotificationTaskModel implements DiagnosticableTreeMixin {

@AsInt() int? get id;@AsString() String? get title;@AsString() String? get dueDate;
/// Create a copy of NotificationTaskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationTaskModelCopyWith<NotificationTaskModel> get copyWith => _$NotificationTaskModelCopyWithImpl<NotificationTaskModel>(this as NotificationTaskModel, _$identity);

  /// Serializes this NotificationTaskModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as NotificationTaskModel;
  properties
    ..add(DiagnosticsProperty('type', 'NotificationTaskModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('title', _this.title))..add(DiagnosticsProperty('dueDate', _this.dueDate));
}

@override
bool operator ==(Object other) {
  final _this = this as NotificationTaskModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationTaskModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationTaskModel;
  return Object.hash(runtimeType,_this.id,_this.title,_this.dueDate);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as NotificationTaskModel;
  return 'NotificationTaskModel(id: ${_this.id}, title: ${_this.title}, dueDate: ${_this.dueDate})';
}


}

/// @nodoc
abstract mixin class $NotificationTaskModelCopyWith<$Res>  {
  factory $NotificationTaskModelCopyWith(NotificationTaskModel value, $Res Function(NotificationTaskModel) _then) = _$NotificationTaskModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id,@AsString() String? title,@AsString() String? dueDate
});




}
/// @nodoc
class _$NotificationTaskModelCopyWithImpl<$Res>
    implements $NotificationTaskModelCopyWith<$Res> {
  _$NotificationTaskModelCopyWithImpl(this._self, this._then);

  final NotificationTaskModel _self;
  final $Res Function(NotificationTaskModel) _then;

/// Create a copy of NotificationTaskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? dueDate = freezed,}) {
  return _then(NotificationTaskModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationTaskModel].
extension NotificationTaskModelPatterns on NotificationTaskModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationTaskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationTaskModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationTaskModel value)  $default,){
final _that = this;
switch (_that) {
case _NotificationTaskModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationTaskModel value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationTaskModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? title, @AsString()  String? dueDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationTaskModel() when $default != null:
return $default(_that.id,_that.title,_that.dueDate);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? title, @AsString()  String? dueDate)  $default,) {final _that = this;
switch (_that) {
case _NotificationTaskModel():
return $default(_that.id,_that.title,_that.dueDate);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id, @AsString()  String? title, @AsString()  String? dueDate)?  $default,) {final _that = this;
switch (_that) {
case _NotificationTaskModel() when $default != null:
return $default(_that.id,_that.title,_that.dueDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationTaskModel with DiagnosticableTreeMixin implements NotificationTaskModel {
  const _NotificationTaskModel({@AsInt() this.id, @AsString() this.title, @AsString() this.dueDate});
  factory _NotificationTaskModel.fromJson(Map<String, dynamic> json) => _$NotificationTaskModelFromJson(json);

@override@AsInt() final  int? id;
@override@AsString() final  String? title;
@override@AsString() final  String? dueDate;

/// Create a copy of NotificationTaskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationTaskModelCopyWith<_NotificationTaskModel> get copyWith => __$NotificationTaskModelCopyWithImpl<_NotificationTaskModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationTaskModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotificationTaskModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('title', title))..add(DiagnosticsProperty('dueDate', dueDate));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationTaskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,dueDate);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotificationTaskModel(id: $id, title: $title, dueDate: $dueDate)';
}


}

/// @nodoc
abstract mixin class _$NotificationTaskModelCopyWith<$Res> implements $NotificationTaskModelCopyWith<$Res> {
  factory _$NotificationTaskModelCopyWith(_NotificationTaskModel value, $Res Function(_NotificationTaskModel) _then) = __$NotificationTaskModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id,@AsString() String? title,@AsString() String? dueDate
});




}
/// @nodoc
class __$NotificationTaskModelCopyWithImpl<$Res>
    implements _$NotificationTaskModelCopyWith<$Res> {
  __$NotificationTaskModelCopyWithImpl(this._self, this._then);

  final _NotificationTaskModel _self;
  final $Res Function(_NotificationTaskModel) _then;

/// Create a copy of NotificationTaskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? dueDate = freezed,}) {
  return _then(_NotificationTaskModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
