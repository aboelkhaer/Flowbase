// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'overtime_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OvertimeModelResponse implements DiagnosticableTreeMixin {

@AsString() String? get message;@AsString() String? get overtimeBonus;
/// Create a copy of OvertimeModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OvertimeModelResponseCopyWith<OvertimeModelResponse> get copyWith => _$OvertimeModelResponseCopyWithImpl<OvertimeModelResponse>(this as OvertimeModelResponse, _$identity);

  /// Serializes this OvertimeModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as OvertimeModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'OvertimeModelResponse'))
    ..add(DiagnosticsProperty('message', _this.message))..add(DiagnosticsProperty('overtimeBonus', _this.overtimeBonus));
}

@override
bool operator ==(Object other) {
  final _this = this as OvertimeModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OvertimeModelResponse&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.overtimeBonus, _this.overtimeBonus) || other.overtimeBonus == _this.overtimeBonus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OvertimeModelResponse;
  return Object.hash(runtimeType,_this.message,_this.overtimeBonus);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as OvertimeModelResponse;
  return 'OvertimeModelResponse(message: ${_this.message}, overtimeBonus: ${_this.overtimeBonus})';
}


}

/// @nodoc
abstract mixin class $OvertimeModelResponseCopyWith<$Res>  {
  factory $OvertimeModelResponseCopyWith(OvertimeModelResponse value, $Res Function(OvertimeModelResponse) _then) = _$OvertimeModelResponseCopyWithImpl;
@useResult
$Res call({
@AsString() String? message,@AsString() String? overtimeBonus
});




}
/// @nodoc
class _$OvertimeModelResponseCopyWithImpl<$Res>
    implements $OvertimeModelResponseCopyWith<$Res> {
  _$OvertimeModelResponseCopyWithImpl(this._self, this._then);

  final OvertimeModelResponse _self;
  final $Res Function(OvertimeModelResponse) _then;

/// Create a copy of OvertimeModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,Object? overtimeBonus = freezed,}) {
  return _then(OvertimeModelResponse(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,overtimeBonus: freezed == overtimeBonus ? _self.overtimeBonus : overtimeBonus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OvertimeModelResponse].
extension OvertimeModelResponsePatterns on OvertimeModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OvertimeModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OvertimeModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OvertimeModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _OvertimeModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OvertimeModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OvertimeModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? message, @AsString()  String? overtimeBonus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OvertimeModelResponse() when $default != null:
return $default(_that.message,_that.overtimeBonus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? message, @AsString()  String? overtimeBonus)  $default,) {final _that = this;
switch (_that) {
case _OvertimeModelResponse():
return $default(_that.message,_that.overtimeBonus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? message, @AsString()  String? overtimeBonus)?  $default,) {final _that = this;
switch (_that) {
case _OvertimeModelResponse() when $default != null:
return $default(_that.message,_that.overtimeBonus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OvertimeModelResponse with DiagnosticableTreeMixin implements OvertimeModelResponse {
  const _OvertimeModelResponse({@AsString() this.message, @AsString() this.overtimeBonus});
  factory _OvertimeModelResponse.fromJson(Map<String, dynamic> json) => _$OvertimeModelResponseFromJson(json);

@override@AsString() final  String? message;
@override@AsString() final  String? overtimeBonus;

/// Create a copy of OvertimeModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OvertimeModelResponseCopyWith<_OvertimeModelResponse> get copyWith => __$OvertimeModelResponseCopyWithImpl<_OvertimeModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OvertimeModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'OvertimeModelResponse'))
    ..add(DiagnosticsProperty('message', message))..add(DiagnosticsProperty('overtimeBonus', overtimeBonus));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OvertimeModelResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.overtimeBonus, overtimeBonus) || other.overtimeBonus == overtimeBonus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,message,overtimeBonus);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'OvertimeModelResponse(message: $message, overtimeBonus: $overtimeBonus)';
}


}

/// @nodoc
abstract mixin class _$OvertimeModelResponseCopyWith<$Res> implements $OvertimeModelResponseCopyWith<$Res> {
  factory _$OvertimeModelResponseCopyWith(_OvertimeModelResponse value, $Res Function(_OvertimeModelResponse) _then) = __$OvertimeModelResponseCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? message,@AsString() String? overtimeBonus
});




}
/// @nodoc
class __$OvertimeModelResponseCopyWithImpl<$Res>
    implements _$OvertimeModelResponseCopyWith<$Res> {
  __$OvertimeModelResponseCopyWithImpl(this._self, this._then);

  final _OvertimeModelResponse _self;
  final $Res Function(_OvertimeModelResponse) _then;

/// Create a copy of OvertimeModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,Object? overtimeBonus = freezed,}) {
  return _then(_OvertimeModelResponse(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,overtimeBonus: freezed == overtimeBonus ? _self.overtimeBonus : overtimeBonus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
