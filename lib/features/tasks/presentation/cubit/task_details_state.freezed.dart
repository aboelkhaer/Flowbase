// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_details_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskDetailsState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TaskDetailsState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDetailsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TaskDetailsState()';
}


}

/// @nodoc
class $TaskDetailsStateCopyWith<$Res>  {
$TaskDetailsStateCopyWith(TaskDetailsState _, $Res Function(TaskDetailsState) __);
}


/// Adds pattern-matching-related methods to [TaskDetailsState].
extension TaskDetailsStatePatterns on TaskDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TaskDetailsLoading value)?  loading,TResult Function( TaskDetailsError value)?  error,TResult Function( TaskDetailsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TaskDetailsLoading() when loading != null:
return loading(_that);case TaskDetailsError() when error != null:
return error(_that);case TaskDetailsLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TaskDetailsLoading value)  loading,required TResult Function( TaskDetailsError value)  error,required TResult Function( TaskDetailsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case TaskDetailsLoading():
return loading(_that);case TaskDetailsError():
return error(_that);case TaskDetailsLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TaskDetailsLoading value)?  loading,TResult? Function( TaskDetailsError value)?  error,TResult? Function( TaskDetailsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case TaskDetailsLoading() when loading != null:
return loading(_that);case TaskDetailsError() when error != null:
return error(_that);case TaskDetailsLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  error,TResult Function( TaskModel task,  bool canUpdate,  TaskStatus? updatingTo,  UiMessage? message)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TaskDetailsLoading() when loading != null:
return loading();case TaskDetailsError() when error != null:
return error(_that.failure);case TaskDetailsLoaded() when loaded != null:
return loaded(_that.task,_that.canUpdate,_that.updatingTo,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  error,required TResult Function( TaskModel task,  bool canUpdate,  TaskStatus? updatingTo,  UiMessage? message)  loaded,}) {final _that = this;
switch (_that) {
case TaskDetailsLoading():
return loading();case TaskDetailsError():
return error(_that.failure);case TaskDetailsLoaded():
return loaded(_that.task,_that.canUpdate,_that.updatingTo,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  error,TResult? Function( TaskModel task,  bool canUpdate,  TaskStatus? updatingTo,  UiMessage? message)?  loaded,}) {final _that = this;
switch (_that) {
case TaskDetailsLoading() when loading != null:
return loading();case TaskDetailsError() when error != null:
return error(_that.failure);case TaskDetailsLoaded() when loaded != null:
return loaded(_that.task,_that.canUpdate,_that.updatingTo,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class TaskDetailsLoading with DiagnosticableTreeMixin implements TaskDetailsState {
  const TaskDetailsLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TaskDetailsState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDetailsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TaskDetailsState.loading()';
}


}




/// @nodoc


class TaskDetailsError with DiagnosticableTreeMixin implements TaskDetailsState {
  const TaskDetailsError(this.failure);
  

 final  Failure failure;

/// Create a copy of TaskDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskDetailsErrorCopyWith<TaskDetailsError> get copyWith => _$TaskDetailsErrorCopyWithImpl<TaskDetailsError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TaskDetailsState.error'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDetailsError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TaskDetailsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $TaskDetailsErrorCopyWith<$Res> implements $TaskDetailsStateCopyWith<$Res> {
  factory $TaskDetailsErrorCopyWith(TaskDetailsError value, $Res Function(TaskDetailsError) _then) = _$TaskDetailsErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$TaskDetailsErrorCopyWithImpl<$Res>
    implements $TaskDetailsErrorCopyWith<$Res> {
  _$TaskDetailsErrorCopyWithImpl(this._self, this._then);

  final TaskDetailsError _self;
  final $Res Function(TaskDetailsError) _then;

/// Create a copy of TaskDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(TaskDetailsError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of TaskDetailsState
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


class TaskDetailsLoaded with DiagnosticableTreeMixin implements TaskDetailsState {
  const TaskDetailsLoaded(this.task, {this.canUpdate = false, this.updatingTo, this.message});
  

 final  TaskModel task;
@JsonKey() final  bool canUpdate;
 final  TaskStatus? updatingTo;
 final  UiMessage? message;

/// Create a copy of TaskDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskDetailsLoadedCopyWith<TaskDetailsLoaded> get copyWith => _$TaskDetailsLoadedCopyWithImpl<TaskDetailsLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TaskDetailsState.loaded'))
    ..add(DiagnosticsProperty('task', task))..add(DiagnosticsProperty('canUpdate', canUpdate))..add(DiagnosticsProperty('updatingTo', updatingTo))..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDetailsLoaded&&(identical(other.task, task) || other.task == task)&&(identical(other.canUpdate, canUpdate) || other.canUpdate == canUpdate)&&(identical(other.updatingTo, updatingTo) || other.updatingTo == updatingTo)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,task,canUpdate,updatingTo,message);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TaskDetailsState.loaded(task: $task, canUpdate: $canUpdate, updatingTo: $updatingTo, message: $message)';
}


}

/// @nodoc
abstract mixin class $TaskDetailsLoadedCopyWith<$Res> implements $TaskDetailsStateCopyWith<$Res> {
  factory $TaskDetailsLoadedCopyWith(TaskDetailsLoaded value, $Res Function(TaskDetailsLoaded) _then) = _$TaskDetailsLoadedCopyWithImpl;
@useResult
$Res call({
 TaskModel task, bool canUpdate, TaskStatus? updatingTo, UiMessage? message
});


$TaskModelCopyWith<$Res> get task;

}
/// @nodoc
class _$TaskDetailsLoadedCopyWithImpl<$Res>
    implements $TaskDetailsLoadedCopyWith<$Res> {
  _$TaskDetailsLoadedCopyWithImpl(this._self, this._then);

  final TaskDetailsLoaded _self;
  final $Res Function(TaskDetailsLoaded) _then;

/// Create a copy of TaskDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,Object? canUpdate = null,Object? updatingTo = freezed,Object? message = freezed,}) {
  return _then(TaskDetailsLoaded(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TaskModel,canUpdate: null == canUpdate ? _self.canUpdate : canUpdate // ignore: cast_nullable_to_non_nullable
as bool,updatingTo: freezed == updatingTo ? _self.updatingTo : updatingTo // ignore: cast_nullable_to_non_nullable
as TaskStatus?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as UiMessage?,
  ));
}

/// Create a copy of TaskDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskModelCopyWith<$Res> get task {
  
  return $TaskModelCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

// dart format on
