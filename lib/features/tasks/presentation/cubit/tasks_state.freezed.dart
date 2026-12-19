// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tasks_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TasksState implements DiagnosticableTreeMixin {

 TaskStatus? get filter;
/// Create a copy of TasksState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasksStateCopyWith<TasksState> get copyWith => _$TasksStateCopyWithImpl<TasksState>(this as TasksState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as TasksState;
  properties
    ..add(DiagnosticsProperty('type', 'TasksState'))
    ..add(DiagnosticsProperty('filter', _this.filter));
}

@override
bool operator ==(Object other) {
  final _this = this as TasksState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TasksState&&(identical(other.filter, _this.filter) || other.filter == _this.filter));
}


@override
int get hashCode {
  final _this = this as TasksState;
  return Object.hash(runtimeType,_this.filter);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as TasksState;
  return 'TasksState(filter: ${_this.filter})';
}


}

/// @nodoc
abstract mixin class $TasksStateCopyWith<$Res>  {
  factory $TasksStateCopyWith(TasksState value, $Res Function(TasksState) _then) = _$TasksStateCopyWithImpl;
@useResult
$Res call({
 TaskStatus? filter
});




}
/// @nodoc
class _$TasksStateCopyWithImpl<$Res>
    implements $TasksStateCopyWith<$Res> {
  _$TasksStateCopyWithImpl(this._self, this._then);

  final TasksState _self;
  final $Res Function(TasksState) _then;

/// Create a copy of TasksState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = freezed,}) {
  return _then(_self.copyWith(
filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TaskStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [TasksState].
extension TasksStatePatterns on TasksState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TasksLoading value)?  loading,TResult Function( TasksError value)?  error,TResult Function( TasksLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TasksLoading() when loading != null:
return loading(_that);case TasksError() when error != null:
return error(_that);case TasksLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TasksLoading value)  loading,required TResult Function( TasksError value)  error,required TResult Function( TasksLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case TasksLoading():
return loading(_that);case TasksError():
return error(_that);case TasksLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TasksLoading value)?  loading,TResult? Function( TasksError value)?  error,TResult? Function( TasksLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case TasksLoading() when loading != null:
return loading(_that);case TasksError() when error != null:
return error(_that);case TasksLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TaskStatus? filter)?  loading,TResult Function( Failure failure,  TaskStatus? filter)?  error,TResult Function( TasksModelResponse tasks,  TaskStatus? filter)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TasksLoading() when loading != null:
return loading(_that.filter);case TasksError() when error != null:
return error(_that.failure,_that.filter);case TasksLoaded() when loaded != null:
return loaded(_that.tasks,_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TaskStatus? filter)  loading,required TResult Function( Failure failure,  TaskStatus? filter)  error,required TResult Function( TasksModelResponse tasks,  TaskStatus? filter)  loaded,}) {final _that = this;
switch (_that) {
case TasksLoading():
return loading(_that.filter);case TasksError():
return error(_that.failure,_that.filter);case TasksLoaded():
return loaded(_that.tasks,_that.filter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TaskStatus? filter)?  loading,TResult? Function( Failure failure,  TaskStatus? filter)?  error,TResult? Function( TasksModelResponse tasks,  TaskStatus? filter)?  loaded,}) {final _that = this;
switch (_that) {
case TasksLoading() when loading != null:
return loading(_that.filter);case TasksError() when error != null:
return error(_that.failure,_that.filter);case TasksLoaded() when loaded != null:
return loaded(_that.tasks,_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class TasksLoading with DiagnosticableTreeMixin implements TasksState {
  const TasksLoading({this.filter});
  

@override final  TaskStatus? filter;

/// Create a copy of TasksState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasksLoadingCopyWith<TasksLoading> get copyWith => _$TasksLoadingCopyWithImpl<TasksLoading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TasksState.loading'))
    ..add(DiagnosticsProperty('filter', filter));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TasksLoading&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TasksState.loading(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $TasksLoadingCopyWith<$Res> implements $TasksStateCopyWith<$Res> {
  factory $TasksLoadingCopyWith(TasksLoading value, $Res Function(TasksLoading) _then) = _$TasksLoadingCopyWithImpl;
@override @useResult
$Res call({
 TaskStatus? filter
});




}
/// @nodoc
class _$TasksLoadingCopyWithImpl<$Res>
    implements $TasksLoadingCopyWith<$Res> {
  _$TasksLoadingCopyWithImpl(this._self, this._then);

  final TasksLoading _self;
  final $Res Function(TasksLoading) _then;

/// Create a copy of TasksState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = freezed,}) {
  return _then(TasksLoading(
filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TaskStatus?,
  ));
}


}

/// @nodoc


class TasksError with DiagnosticableTreeMixin implements TasksState {
  const TasksError(this.failure, {this.filter});
  

 final  Failure failure;
@override final  TaskStatus? filter;

/// Create a copy of TasksState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasksErrorCopyWith<TasksError> get copyWith => _$TasksErrorCopyWithImpl<TasksError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TasksState.error'))
    ..add(DiagnosticsProperty('failure', failure))..add(DiagnosticsProperty('filter', filter));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TasksError&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure,filter);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TasksState.error(failure: $failure, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $TasksErrorCopyWith<$Res> implements $TasksStateCopyWith<$Res> {
  factory $TasksErrorCopyWith(TasksError value, $Res Function(TasksError) _then) = _$TasksErrorCopyWithImpl;
@override @useResult
$Res call({
 Failure failure, TaskStatus? filter
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$TasksErrorCopyWithImpl<$Res>
    implements $TasksErrorCopyWith<$Res> {
  _$TasksErrorCopyWithImpl(this._self, this._then);

  final TasksError _self;
  final $Res Function(TasksError) _then;

/// Create a copy of TasksState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? filter = freezed,}) {
  return _then(TasksError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TaskStatus?,
  ));
}

/// Create a copy of TasksState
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


class TasksLoaded with DiagnosticableTreeMixin implements TasksState {
  const TasksLoaded(this.tasks, {this.filter});
  

 final  TasksModelResponse tasks;
@override final  TaskStatus? filter;

/// Create a copy of TasksState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasksLoadedCopyWith<TasksLoaded> get copyWith => _$TasksLoadedCopyWithImpl<TasksLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TasksState.loaded'))
    ..add(DiagnosticsProperty('tasks', tasks))..add(DiagnosticsProperty('filter', filter));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TasksLoaded&&(identical(other.tasks, tasks) || other.tasks == tasks)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tasks,filter);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TasksState.loaded(tasks: $tasks, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $TasksLoadedCopyWith<$Res> implements $TasksStateCopyWith<$Res> {
  factory $TasksLoadedCopyWith(TasksLoaded value, $Res Function(TasksLoaded) _then) = _$TasksLoadedCopyWithImpl;
@override @useResult
$Res call({
 TasksModelResponse tasks, TaskStatus? filter
});


$TasksModelResponseCopyWith<$Res> get tasks;

}
/// @nodoc
class _$TasksLoadedCopyWithImpl<$Res>
    implements $TasksLoadedCopyWith<$Res> {
  _$TasksLoadedCopyWithImpl(this._self, this._then);

  final TasksLoaded _self;
  final $Res Function(TasksLoaded) _then;

/// Create a copy of TasksState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tasks = null,Object? filter = freezed,}) {
  return _then(TasksLoaded(
null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as TasksModelResponse,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TaskStatus?,
  ));
}

/// Create a copy of TasksState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TasksModelResponseCopyWith<$Res> get tasks {
  
  return $TasksModelResponseCopyWith<$Res>(_self.tasks, (value) {
    return _then(_self.copyWith(tasks: value));
  });
}
}

// dart format on
