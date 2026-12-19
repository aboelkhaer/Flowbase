// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'punch_type_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PunchTypeRequestBody implements DiagnosticableTreeMixin {

 String get type;
/// Create a copy of PunchTypeRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PunchTypeRequestBodyCopyWith<PunchTypeRequestBody> get copyWith => _$PunchTypeRequestBodyCopyWithImpl<PunchTypeRequestBody>(this as PunchTypeRequestBody, _$identity);

  /// Serializes this PunchTypeRequestBody to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as PunchTypeRequestBody;
  properties
    ..add(DiagnosticsProperty('type', 'PunchTypeRequestBody'))
    ..add(DiagnosticsProperty('type', _this.type));
}

@override
bool operator ==(Object other) {
  final _this = this as PunchTypeRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PunchTypeRequestBody&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PunchTypeRequestBody;
  return Object.hash(runtimeType,_this.type);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as PunchTypeRequestBody;
  return 'PunchTypeRequestBody(type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $PunchTypeRequestBodyCopyWith<$Res>  {
  factory $PunchTypeRequestBodyCopyWith(PunchTypeRequestBody value, $Res Function(PunchTypeRequestBody) _then) = _$PunchTypeRequestBodyCopyWithImpl;
@useResult
$Res call({
 String type
});




}
/// @nodoc
class _$PunchTypeRequestBodyCopyWithImpl<$Res>
    implements $PunchTypeRequestBodyCopyWith<$Res> {
  _$PunchTypeRequestBodyCopyWithImpl(this._self, this._then);

  final PunchTypeRequestBody _self;
  final $Res Function(PunchTypeRequestBody) _then;

/// Create a copy of PunchTypeRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,}) {
  return _then(PunchTypeRequestBody(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PunchTypeRequestBody].
extension PunchTypeRequestBodyPatterns on PunchTypeRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PunchTypeRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PunchTypeRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PunchTypeRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _PunchTypeRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PunchTypeRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _PunchTypeRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PunchTypeRequestBody() when $default != null:
return $default(_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type)  $default,) {final _that = this;
switch (_that) {
case _PunchTypeRequestBody():
return $default(_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type)?  $default,) {final _that = this;
switch (_that) {
case _PunchTypeRequestBody() when $default != null:
return $default(_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PunchTypeRequestBody with DiagnosticableTreeMixin implements PunchTypeRequestBody {
  const _PunchTypeRequestBody({required this.type});
  factory _PunchTypeRequestBody.fromJson(Map<String, dynamic> json) => _$PunchTypeRequestBodyFromJson(json);

@override final  String type;

/// Create a copy of PunchTypeRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PunchTypeRequestBodyCopyWith<_PunchTypeRequestBody> get copyWith => __$PunchTypeRequestBodyCopyWithImpl<_PunchTypeRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PunchTypeRequestBodyToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PunchTypeRequestBody'))
    ..add(DiagnosticsProperty('type', type));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PunchTypeRequestBody&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PunchTypeRequestBody(type: $type)';
}


}

/// @nodoc
abstract mixin class _$PunchTypeRequestBodyCopyWith<$Res> implements $PunchTypeRequestBodyCopyWith<$Res> {
  factory _$PunchTypeRequestBodyCopyWith(_PunchTypeRequestBody value, $Res Function(_PunchTypeRequestBody) _then) = __$PunchTypeRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String type
});




}
/// @nodoc
class __$PunchTypeRequestBodyCopyWithImpl<$Res>
    implements _$PunchTypeRequestBodyCopyWith<$Res> {
  __$PunchTypeRequestBodyCopyWithImpl(this._self, this._then);

  final _PunchTypeRequestBody _self;
  final $Res Function(_PunchTypeRequestBody) _then;

/// Create a copy of PunchTypeRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,}) {
  return _then(_PunchTypeRequestBody(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
