// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vacation_status_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VacationStatusRequestBody implements DiagnosticableTreeMixin {

 String get status;
/// Create a copy of VacationStatusRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationStatusRequestBodyCopyWith<VacationStatusRequestBody> get copyWith => _$VacationStatusRequestBodyCopyWithImpl<VacationStatusRequestBody>(this as VacationStatusRequestBody, _$identity);

  /// Serializes this VacationStatusRequestBody to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as VacationStatusRequestBody;
  properties
    ..add(DiagnosticsProperty('type', 'VacationStatusRequestBody'))
    ..add(DiagnosticsProperty('status', _this.status));
}

@override
bool operator ==(Object other) {
  final _this = this as VacationStatusRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationStatusRequestBody&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VacationStatusRequestBody;
  return Object.hash(runtimeType,_this.status);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as VacationStatusRequestBody;
  return 'VacationStatusRequestBody(status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $VacationStatusRequestBodyCopyWith<$Res>  {
  factory $VacationStatusRequestBodyCopyWith(VacationStatusRequestBody value, $Res Function(VacationStatusRequestBody) _then) = _$VacationStatusRequestBodyCopyWithImpl;
@useResult
$Res call({
 String status
});




}
/// @nodoc
class _$VacationStatusRequestBodyCopyWithImpl<$Res>
    implements $VacationStatusRequestBodyCopyWith<$Res> {
  _$VacationStatusRequestBodyCopyWithImpl(this._self, this._then);

  final VacationStatusRequestBody _self;
  final $Res Function(VacationStatusRequestBody) _then;

/// Create a copy of VacationStatusRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,}) {
  return _then(VacationStatusRequestBody(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VacationStatusRequestBody].
extension VacationStatusRequestBodyPatterns on VacationStatusRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VacationStatusRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VacationStatusRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VacationStatusRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _VacationStatusRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VacationStatusRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _VacationStatusRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VacationStatusRequestBody() when $default != null:
return $default(_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status)  $default,) {final _that = this;
switch (_that) {
case _VacationStatusRequestBody():
return $default(_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status)?  $default,) {final _that = this;
switch (_that) {
case _VacationStatusRequestBody() when $default != null:
return $default(_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VacationStatusRequestBody with DiagnosticableTreeMixin implements VacationStatusRequestBody {
  const _VacationStatusRequestBody({required this.status});
  factory _VacationStatusRequestBody.fromJson(Map<String, dynamic> json) => _$VacationStatusRequestBodyFromJson(json);

@override final  String status;

/// Create a copy of VacationStatusRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VacationStatusRequestBodyCopyWith<_VacationStatusRequestBody> get copyWith => __$VacationStatusRequestBodyCopyWithImpl<_VacationStatusRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VacationStatusRequestBodyToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationStatusRequestBody'))
    ..add(DiagnosticsProperty('status', status));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VacationStatusRequestBody&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationStatusRequestBody(status: $status)';
}


}

/// @nodoc
abstract mixin class _$VacationStatusRequestBodyCopyWith<$Res> implements $VacationStatusRequestBodyCopyWith<$Res> {
  factory _$VacationStatusRequestBodyCopyWith(_VacationStatusRequestBody value, $Res Function(_VacationStatusRequestBody) _then) = __$VacationStatusRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String status
});




}
/// @nodoc
class __$VacationStatusRequestBodyCopyWithImpl<$Res>
    implements _$VacationStatusRequestBodyCopyWith<$Res> {
  __$VacationStatusRequestBodyCopyWithImpl(this._self, this._then);

  final _VacationStatusRequestBody _self;
  final $Res Function(_VacationStatusRequestBody) _then;

/// Create a copy of VacationStatusRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(_VacationStatusRequestBody(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
