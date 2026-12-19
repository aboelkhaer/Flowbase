// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotificationsState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotificationsState()';
}


}

/// @nodoc
class $NotificationsStateCopyWith<$Res>  {
$NotificationsStateCopyWith(NotificationsState _, $Res Function(NotificationsState) __);
}


/// Adds pattern-matching-related methods to [NotificationsState].
extension NotificationsStatePatterns on NotificationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NotificationsLoading value)?  loading,TResult Function( NotificationsError value)?  error,TResult Function( NotificationsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NotificationsLoading() when loading != null:
return loading(_that);case NotificationsError() when error != null:
return error(_that);case NotificationsLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NotificationsLoading value)  loading,required TResult Function( NotificationsError value)  error,required TResult Function( NotificationsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case NotificationsLoading():
return loading(_that);case NotificationsError():
return error(_that);case NotificationsLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NotificationsLoading value)?  loading,TResult? Function( NotificationsError value)?  error,TResult? Function( NotificationsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case NotificationsLoading() when loading != null:
return loading(_that);case NotificationsError() when error != null:
return error(_that);case NotificationsLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  error,TResult Function( List<NotificationModel> today,  List<NotificationModel> earlier,  int page,  bool hasMore,  bool isLoadingMore,  String? actionError)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NotificationsLoading() when loading != null:
return loading();case NotificationsError() when error != null:
return error(_that.failure);case NotificationsLoaded() when loaded != null:
return loaded(_that.today,_that.earlier,_that.page,_that.hasMore,_that.isLoadingMore,_that.actionError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  error,required TResult Function( List<NotificationModel> today,  List<NotificationModel> earlier,  int page,  bool hasMore,  bool isLoadingMore,  String? actionError)  loaded,}) {final _that = this;
switch (_that) {
case NotificationsLoading():
return loading();case NotificationsError():
return error(_that.failure);case NotificationsLoaded():
return loaded(_that.today,_that.earlier,_that.page,_that.hasMore,_that.isLoadingMore,_that.actionError);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  error,TResult? Function( List<NotificationModel> today,  List<NotificationModel> earlier,  int page,  bool hasMore,  bool isLoadingMore,  String? actionError)?  loaded,}) {final _that = this;
switch (_that) {
case NotificationsLoading() when loading != null:
return loading();case NotificationsError() when error != null:
return error(_that.failure);case NotificationsLoaded() when loaded != null:
return loaded(_that.today,_that.earlier,_that.page,_that.hasMore,_that.isLoadingMore,_that.actionError);case _:
  return null;

}
}

}

/// @nodoc


class NotificationsLoading with DiagnosticableTreeMixin implements NotificationsState {
  const NotificationsLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotificationsState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotificationsState.loading()';
}


}




/// @nodoc


class NotificationsError with DiagnosticableTreeMixin implements NotificationsState {
  const NotificationsError(this.failure);
  

 final  Failure failure;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsErrorCopyWith<NotificationsError> get copyWith => _$NotificationsErrorCopyWithImpl<NotificationsError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotificationsState.error'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotificationsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $NotificationsErrorCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory $NotificationsErrorCopyWith(NotificationsError value, $Res Function(NotificationsError) _then) = _$NotificationsErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$NotificationsErrorCopyWithImpl<$Res>
    implements $NotificationsErrorCopyWith<$Res> {
  _$NotificationsErrorCopyWithImpl(this._self, this._then);

  final NotificationsError _self;
  final $Res Function(NotificationsError) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(NotificationsError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class NotificationsLoaded with DiagnosticableTreeMixin implements NotificationsState {
  const NotificationsLoaded({required  List<NotificationModel> today, required  List<NotificationModel> earlier, this.page = 1, this.hasMore = false, this.isLoadingMore = false, this.actionError}): _today = today,_earlier = earlier;
  

 final  List<NotificationModel> _today;
 List<NotificationModel> get today {
  if (_today is EqualUnmodifiableListView) return _today;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_today);
}

 final  List<NotificationModel> _earlier;
 List<NotificationModel> get earlier {
  if (_earlier is EqualUnmodifiableListView) return _earlier;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_earlier);
}

@JsonKey() final  int page;
@JsonKey() final  bool hasMore;
@JsonKey() final  bool isLoadingMore;
 final  String? actionError;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsLoadedCopyWith<NotificationsLoaded> get copyWith => _$NotificationsLoadedCopyWithImpl<NotificationsLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotificationsState.loaded'))
    ..add(DiagnosticsProperty('today', today))..add(DiagnosticsProperty('earlier', earlier))..add(DiagnosticsProperty('page', page))..add(DiagnosticsProperty('hasMore', hasMore))..add(DiagnosticsProperty('isLoadingMore', isLoadingMore))..add(DiagnosticsProperty('actionError', actionError));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsLoaded&&const DeepCollectionEquality().equals(other.today, _today)&&const DeepCollectionEquality().equals(other.earlier, _earlier)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.actionError, actionError) || other.actionError == actionError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_today),const DeepCollectionEquality().hash(_earlier),page,hasMore,isLoadingMore,actionError);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotificationsState.loaded(today: $today, earlier: $earlier, page: $page, hasMore: $hasMore, isLoadingMore: $isLoadingMore, actionError: $actionError)';
}


}

/// @nodoc
abstract mixin class $NotificationsLoadedCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory $NotificationsLoadedCopyWith(NotificationsLoaded value, $Res Function(NotificationsLoaded) _then) = _$NotificationsLoadedCopyWithImpl;
@useResult
$Res call({
 List<NotificationModel> today, List<NotificationModel> earlier, int page, bool hasMore, bool isLoadingMore, String? actionError
});




}
/// @nodoc
class _$NotificationsLoadedCopyWithImpl<$Res>
    implements $NotificationsLoadedCopyWith<$Res> {
  _$NotificationsLoadedCopyWithImpl(this._self, this._then);

  final NotificationsLoaded _self;
  final $Res Function(NotificationsLoaded) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? today = null,Object? earlier = null,Object? page = null,Object? hasMore = null,Object? isLoadingMore = null,Object? actionError = freezed,}) {
  return _then(NotificationsLoaded(
today: null == today ? _self._today : today // ignore: cast_nullable_to_non_nullable
as List<NotificationModel>,earlier: null == earlier ? _self._earlier : earlier // ignore: cast_nullable_to_non_nullable
as List<NotificationModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,actionError: freezed == actionError ? _self.actionError : actionError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
