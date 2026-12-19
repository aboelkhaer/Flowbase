// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attend_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendModelResponse implements DiagnosticableTreeMixin {

@AsString() String? get message;@AsBool() bool? get requiresDelayReason;@AsString() String? get delayMinutes;
/// Create a copy of AttendModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendModelResponseCopyWith<AttendModelResponse> get copyWith => _$AttendModelResponseCopyWithImpl<AttendModelResponse>(this as AttendModelResponse, _$identity);

  /// Serializes this AttendModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as AttendModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'AttendModelResponse'))
    ..add(DiagnosticsProperty('message', _this.message))..add(DiagnosticsProperty('requiresDelayReason', _this.requiresDelayReason))..add(DiagnosticsProperty('delayMinutes', _this.delayMinutes));
}

@override
bool operator ==(Object other) {
  final _this = this as AttendModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendModelResponse&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.requiresDelayReason, _this.requiresDelayReason) || other.requiresDelayReason == _this.requiresDelayReason)&&(identical(other.delayMinutes, _this.delayMinutes) || other.delayMinutes == _this.delayMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendModelResponse;
  return Object.hash(runtimeType,_this.message,_this.requiresDelayReason,_this.delayMinutes);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as AttendModelResponse;
  return 'AttendModelResponse(message: ${_this.message}, requiresDelayReason: ${_this.requiresDelayReason}, delayMinutes: ${_this.delayMinutes})';
}


}

/// @nodoc
abstract mixin class $AttendModelResponseCopyWith<$Res>  {
  factory $AttendModelResponseCopyWith(AttendModelResponse value, $Res Function(AttendModelResponse) _then) = _$AttendModelResponseCopyWithImpl;
@useResult
$Res call({
@AsString() String? message,@AsBool() bool? requiresDelayReason,@AsString() String? delayMinutes
});




}
/// @nodoc
class _$AttendModelResponseCopyWithImpl<$Res>
    implements $AttendModelResponseCopyWith<$Res> {
  _$AttendModelResponseCopyWithImpl(this._self, this._then);

  final AttendModelResponse _self;
  final $Res Function(AttendModelResponse) _then;

/// Create a copy of AttendModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,Object? requiresDelayReason = freezed,Object? delayMinutes = freezed,}) {
  return _then(AttendModelResponse(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,requiresDelayReason: freezed == requiresDelayReason ? _self.requiresDelayReason : requiresDelayReason // ignore: cast_nullable_to_non_nullable
as bool?,delayMinutes: freezed == delayMinutes ? _self.delayMinutes : delayMinutes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendModelResponse].
extension AttendModelResponsePatterns on AttendModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _AttendModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AttendModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? message, @AsBool()  bool? requiresDelayReason, @AsString()  String? delayMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendModelResponse() when $default != null:
return $default(_that.message,_that.requiresDelayReason,_that.delayMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? message, @AsBool()  bool? requiresDelayReason, @AsString()  String? delayMinutes)  $default,) {final _that = this;
switch (_that) {
case _AttendModelResponse():
return $default(_that.message,_that.requiresDelayReason,_that.delayMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? message, @AsBool()  bool? requiresDelayReason, @AsString()  String? delayMinutes)?  $default,) {final _that = this;
switch (_that) {
case _AttendModelResponse() when $default != null:
return $default(_that.message,_that.requiresDelayReason,_that.delayMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendModelResponse extends AttendModelResponse with DiagnosticableTreeMixin {
  const _AttendModelResponse({@AsString() this.message, @AsBool() this.requiresDelayReason, @AsString() this.delayMinutes}): super._();
  factory _AttendModelResponse.fromJson(Map<String, dynamic> json) => _$AttendModelResponseFromJson(json);

@override@AsString() final  String? message;
@override@AsBool() final  bool? requiresDelayReason;
@override@AsString() final  String? delayMinutes;

/// Create a copy of AttendModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendModelResponseCopyWith<_AttendModelResponse> get copyWith => __$AttendModelResponseCopyWithImpl<_AttendModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AttendModelResponse'))
    ..add(DiagnosticsProperty('message', message))..add(DiagnosticsProperty('requiresDelayReason', requiresDelayReason))..add(DiagnosticsProperty('delayMinutes', delayMinutes));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendModelResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.requiresDelayReason, requiresDelayReason) || other.requiresDelayReason == requiresDelayReason)&&(identical(other.delayMinutes, delayMinutes) || other.delayMinutes == delayMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,message,requiresDelayReason,delayMinutes);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AttendModelResponse(message: $message, requiresDelayReason: $requiresDelayReason, delayMinutes: $delayMinutes)';
}


}

/// @nodoc
abstract mixin class _$AttendModelResponseCopyWith<$Res> implements $AttendModelResponseCopyWith<$Res> {
  factory _$AttendModelResponseCopyWith(_AttendModelResponse value, $Res Function(_AttendModelResponse) _then) = __$AttendModelResponseCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? message,@AsBool() bool? requiresDelayReason,@AsString() String? delayMinutes
});




}
/// @nodoc
class __$AttendModelResponseCopyWithImpl<$Res>
    implements _$AttendModelResponseCopyWith<$Res> {
  __$AttendModelResponseCopyWithImpl(this._self, this._then);

  final _AttendModelResponse _self;
  final $Res Function(_AttendModelResponse) _then;

/// Create a copy of AttendModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,Object? requiresDelayReason = freezed,Object? delayMinutes = freezed,}) {
  return _then(_AttendModelResponse(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,requiresDelayReason: freezed == requiresDelayReason ? _self.requiresDelayReason : requiresDelayReason // ignore: cast_nullable_to_non_nullable
as bool?,delayMinutes: freezed == delayMinutes ? _self.delayMinutes : delayMinutes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
