// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tasks_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TasksModelResponse implements DiagnosticableTreeMixin {

@AsBool() bool? get canCreate;@AsBool() bool? get canUpdate; List<TaskModel> get data;
/// Create a copy of TasksModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasksModelResponseCopyWith<TasksModelResponse> get copyWith => _$TasksModelResponseCopyWithImpl<TasksModelResponse>(this as TasksModelResponse, _$identity);

  /// Serializes this TasksModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as TasksModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'TasksModelResponse'))
    ..add(DiagnosticsProperty('canCreate', _this.canCreate))..add(DiagnosticsProperty('canUpdate', _this.canUpdate))..add(DiagnosticsProperty('data', _this.data));
}

@override
bool operator ==(Object other) {
  final _this = this as TasksModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TasksModelResponse&&(identical(other.canCreate, _this.canCreate) || other.canCreate == _this.canCreate)&&(identical(other.canUpdate, _this.canUpdate) || other.canUpdate == _this.canUpdate)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TasksModelResponse;
  return Object.hash(runtimeType,_this.canCreate,_this.canUpdate,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as TasksModelResponse;
  return 'TasksModelResponse(canCreate: ${_this.canCreate}, canUpdate: ${_this.canUpdate}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $TasksModelResponseCopyWith<$Res>  {
  factory $TasksModelResponseCopyWith(TasksModelResponse value, $Res Function(TasksModelResponse) _then) = _$TasksModelResponseCopyWithImpl;
@useResult
$Res call({
@AsBool() bool? canCreate,@AsBool() bool? canUpdate, List<TaskModel> data
});




}
/// @nodoc
class _$TasksModelResponseCopyWithImpl<$Res>
    implements $TasksModelResponseCopyWith<$Res> {
  _$TasksModelResponseCopyWithImpl(this._self, this._then);

  final TasksModelResponse _self;
  final $Res Function(TasksModelResponse) _then;

/// Create a copy of TasksModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? canCreate = freezed,Object? canUpdate = freezed,Object? data = null,}) {
  return _then(TasksModelResponse(
canCreate: freezed == canCreate ? _self.canCreate : canCreate // ignore: cast_nullable_to_non_nullable
as bool?,canUpdate: freezed == canUpdate ? _self.canUpdate : canUpdate // ignore: cast_nullable_to_non_nullable
as bool?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<TaskModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [TasksModelResponse].
extension TasksModelResponsePatterns on TasksModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TasksModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TasksModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TasksModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _TasksModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TasksModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TasksModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsBool()  bool? canCreate, @AsBool()  bool? canUpdate,  List<TaskModel> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TasksModelResponse() when $default != null:
return $default(_that.canCreate,_that.canUpdate,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsBool()  bool? canCreate, @AsBool()  bool? canUpdate,  List<TaskModel> data)  $default,) {final _that = this;
switch (_that) {
case _TasksModelResponse():
return $default(_that.canCreate,_that.canUpdate,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsBool()  bool? canCreate, @AsBool()  bool? canUpdate,  List<TaskModel> data)?  $default,) {final _that = this;
switch (_that) {
case _TasksModelResponse() when $default != null:
return $default(_that.canCreate,_that.canUpdate,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TasksModelResponse with DiagnosticableTreeMixin implements TasksModelResponse {
  const _TasksModelResponse({@AsBool() this.canCreate, @AsBool() this.canUpdate,  List<TaskModel> data = const <TaskModel>[]}): _data = data;
  factory _TasksModelResponse.fromJson(Map<String, dynamic> json) => _$TasksModelResponseFromJson(json);

@override@AsBool() final  bool? canCreate;
@override@AsBool() final  bool? canUpdate;
 final  List<TaskModel> _data;
@override@JsonKey() List<TaskModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of TasksModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TasksModelResponseCopyWith<_TasksModelResponse> get copyWith => __$TasksModelResponseCopyWithImpl<_TasksModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TasksModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TasksModelResponse'))
    ..add(DiagnosticsProperty('canCreate', canCreate))..add(DiagnosticsProperty('canUpdate', canUpdate))..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TasksModelResponse&&(identical(other.canCreate, canCreate) || other.canCreate == canCreate)&&(identical(other.canUpdate, canUpdate) || other.canUpdate == canUpdate)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,canCreate,canUpdate,const DeepCollectionEquality().hash(_data));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TasksModelResponse(canCreate: $canCreate, canUpdate: $canUpdate, data: $data)';
}


}

/// @nodoc
abstract mixin class _$TasksModelResponseCopyWith<$Res> implements $TasksModelResponseCopyWith<$Res> {
  factory _$TasksModelResponseCopyWith(_TasksModelResponse value, $Res Function(_TasksModelResponse) _then) = __$TasksModelResponseCopyWithImpl;
@override @useResult
$Res call({
@AsBool() bool? canCreate,@AsBool() bool? canUpdate, List<TaskModel> data
});




}
/// @nodoc
class __$TasksModelResponseCopyWithImpl<$Res>
    implements _$TasksModelResponseCopyWith<$Res> {
  __$TasksModelResponseCopyWithImpl(this._self, this._then);

  final _TasksModelResponse _self;
  final $Res Function(_TasksModelResponse) _then;

/// Create a copy of TasksModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? canCreate = freezed,Object? canUpdate = freezed,Object? data = null,}) {
  return _then(_TasksModelResponse(
canCreate: freezed == canCreate ? _self.canCreate : canCreate // ignore: cast_nullable_to_non_nullable
as bool?,canUpdate: freezed == canUpdate ? _self.canUpdate : canUpdate // ignore: cast_nullable_to_non_nullable
as bool?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<TaskModel>,
  ));
}


}

// dart format on
