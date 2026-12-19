// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_details_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskDetailsModelResponse implements DiagnosticableTreeMixin {

 TaskModel? get data;@AsBool() bool? get canUpdate;
/// Create a copy of TaskDetailsModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskDetailsModelResponseCopyWith<TaskDetailsModelResponse> get copyWith => _$TaskDetailsModelResponseCopyWithImpl<TaskDetailsModelResponse>(this as TaskDetailsModelResponse, _$identity);

  /// Serializes this TaskDetailsModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as TaskDetailsModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'TaskDetailsModelResponse'))
    ..add(DiagnosticsProperty('data', _this.data))..add(DiagnosticsProperty('canUpdate', _this.canUpdate));
}

@override
bool operator ==(Object other) {
  final _this = this as TaskDetailsModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDetailsModelResponse&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.canUpdate, _this.canUpdate) || other.canUpdate == _this.canUpdate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskDetailsModelResponse;
  return Object.hash(runtimeType,_this.data,_this.canUpdate);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as TaskDetailsModelResponse;
  return 'TaskDetailsModelResponse(data: ${_this.data}, canUpdate: ${_this.canUpdate})';
}


}

/// @nodoc
abstract mixin class $TaskDetailsModelResponseCopyWith<$Res>  {
  factory $TaskDetailsModelResponseCopyWith(TaskDetailsModelResponse value, $Res Function(TaskDetailsModelResponse) _then) = _$TaskDetailsModelResponseCopyWithImpl;
@useResult
$Res call({
 TaskModel? data,@AsBool() bool? canUpdate
});


$TaskModelCopyWith<$Res>? get data;

}
/// @nodoc
class _$TaskDetailsModelResponseCopyWithImpl<$Res>
    implements $TaskDetailsModelResponseCopyWith<$Res> {
  _$TaskDetailsModelResponseCopyWithImpl(this._self, this._then);

  final TaskDetailsModelResponse _self;
  final $Res Function(TaskDetailsModelResponse) _then;

/// Create a copy of TaskDetailsModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? canUpdate = freezed,}) {
  return _then(TaskDetailsModelResponse(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TaskModel?,canUpdate: freezed == canUpdate ? _self.canUpdate : canUpdate // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of TaskDetailsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskModelCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $TaskModelCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [TaskDetailsModelResponse].
extension TaskDetailsModelResponsePatterns on TaskDetailsModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskDetailsModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskDetailsModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskDetailsModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _TaskDetailsModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskDetailsModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TaskDetailsModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TaskModel? data, @AsBool()  bool? canUpdate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskDetailsModelResponse() when $default != null:
return $default(_that.data,_that.canUpdate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TaskModel? data, @AsBool()  bool? canUpdate)  $default,) {final _that = this;
switch (_that) {
case _TaskDetailsModelResponse():
return $default(_that.data,_that.canUpdate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TaskModel? data, @AsBool()  bool? canUpdate)?  $default,) {final _that = this;
switch (_that) {
case _TaskDetailsModelResponse() when $default != null:
return $default(_that.data,_that.canUpdate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskDetailsModelResponse with DiagnosticableTreeMixin implements TaskDetailsModelResponse {
  const _TaskDetailsModelResponse({this.data, @AsBool() this.canUpdate});
  factory _TaskDetailsModelResponse.fromJson(Map<String, dynamic> json) => _$TaskDetailsModelResponseFromJson(json);

@override final  TaskModel? data;
@override@AsBool() final  bool? canUpdate;

/// Create a copy of TaskDetailsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskDetailsModelResponseCopyWith<_TaskDetailsModelResponse> get copyWith => __$TaskDetailsModelResponseCopyWithImpl<_TaskDetailsModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskDetailsModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TaskDetailsModelResponse'))
    ..add(DiagnosticsProperty('data', data))..add(DiagnosticsProperty('canUpdate', canUpdate));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskDetailsModelResponse&&(identical(other.data, data) || other.data == data)&&(identical(other.canUpdate, canUpdate) || other.canUpdate == canUpdate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,data,canUpdate);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TaskDetailsModelResponse(data: $data, canUpdate: $canUpdate)';
}


}

/// @nodoc
abstract mixin class _$TaskDetailsModelResponseCopyWith<$Res> implements $TaskDetailsModelResponseCopyWith<$Res> {
  factory _$TaskDetailsModelResponseCopyWith(_TaskDetailsModelResponse value, $Res Function(_TaskDetailsModelResponse) _then) = __$TaskDetailsModelResponseCopyWithImpl;
@override @useResult
$Res call({
 TaskModel? data,@AsBool() bool? canUpdate
});


@override $TaskModelCopyWith<$Res>? get data;

}
/// @nodoc
class __$TaskDetailsModelResponseCopyWithImpl<$Res>
    implements _$TaskDetailsModelResponseCopyWith<$Res> {
  __$TaskDetailsModelResponseCopyWithImpl(this._self, this._then);

  final _TaskDetailsModelResponse _self;
  final $Res Function(_TaskDetailsModelResponse) _then;

/// Create a copy of TaskDetailsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? canUpdate = freezed,}) {
  return _then(_TaskDetailsModelResponse(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TaskModel?,canUpdate: freezed == canUpdate ? _self.canUpdate : canUpdate // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of TaskDetailsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskModelCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $TaskModelCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
