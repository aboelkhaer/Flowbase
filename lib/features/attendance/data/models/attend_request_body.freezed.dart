// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attend_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendRequestBody implements DiagnosticableTreeMixin {

 double get latitude; double get longitude; String get type; String? get askedNote;
/// Create a copy of AttendRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendRequestBodyCopyWith<AttendRequestBody> get copyWith => _$AttendRequestBodyCopyWithImpl<AttendRequestBody>(this as AttendRequestBody, _$identity);

  /// Serializes this AttendRequestBody to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as AttendRequestBody;
  properties
    ..add(DiagnosticsProperty('type', 'AttendRequestBody'))
    ..add(DiagnosticsProperty('latitude', _this.latitude))..add(DiagnosticsProperty('longitude', _this.longitude))..add(DiagnosticsProperty('type', _this.type))..add(DiagnosticsProperty('askedNote', _this.askedNote));
}

@override
bool operator ==(Object other) {
  final _this = this as AttendRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendRequestBody&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.askedNote, _this.askedNote) || other.askedNote == _this.askedNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendRequestBody;
  return Object.hash(runtimeType,_this.latitude,_this.longitude,_this.type,_this.askedNote);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as AttendRequestBody;
  return 'AttendRequestBody(latitude: ${_this.latitude}, longitude: ${_this.longitude}, type: ${_this.type}, askedNote: ${_this.askedNote})';
}


}

/// @nodoc
abstract mixin class $AttendRequestBodyCopyWith<$Res>  {
  factory $AttendRequestBodyCopyWith(AttendRequestBody value, $Res Function(AttendRequestBody) _then) = _$AttendRequestBodyCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, String type, String? askedNote
});




}
/// @nodoc
class _$AttendRequestBodyCopyWithImpl<$Res>
    implements $AttendRequestBodyCopyWith<$Res> {
  _$AttendRequestBodyCopyWithImpl(this._self, this._then);

  final AttendRequestBody _self;
  final $Res Function(AttendRequestBody) _then;

/// Create a copy of AttendRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? type = null,Object? askedNote = freezed,}) {
  return _then(AttendRequestBody(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,askedNote: freezed == askedNote ? _self.askedNote : askedNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendRequestBody].
extension AttendRequestBodyPatterns on AttendRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _AttendRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _AttendRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String type,  String? askedNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendRequestBody() when $default != null:
return $default(_that.latitude,_that.longitude,_that.type,_that.askedNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String type,  String? askedNote)  $default,) {final _that = this;
switch (_that) {
case _AttendRequestBody():
return $default(_that.latitude,_that.longitude,_that.type,_that.askedNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  String type,  String? askedNote)?  $default,) {final _that = this;
switch (_that) {
case _AttendRequestBody() when $default != null:
return $default(_that.latitude,_that.longitude,_that.type,_that.askedNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendRequestBody with DiagnosticableTreeMixin implements AttendRequestBody {
  const _AttendRequestBody({required this.latitude, required this.longitude, required this.type, this.askedNote});
  factory _AttendRequestBody.fromJson(Map<String, dynamic> json) => _$AttendRequestBodyFromJson(json);

@override final  double latitude;
@override final  double longitude;
@override final  String type;
@override final  String? askedNote;

/// Create a copy of AttendRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendRequestBodyCopyWith<_AttendRequestBody> get copyWith => __$AttendRequestBodyCopyWithImpl<_AttendRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendRequestBodyToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AttendRequestBody'))
    ..add(DiagnosticsProperty('latitude', latitude))..add(DiagnosticsProperty('longitude', longitude))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('askedNote', askedNote));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendRequestBody&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.type, type) || other.type == type)&&(identical(other.askedNote, askedNote) || other.askedNote == askedNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude,type,askedNote);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AttendRequestBody(latitude: $latitude, longitude: $longitude, type: $type, askedNote: $askedNote)';
}


}

/// @nodoc
abstract mixin class _$AttendRequestBodyCopyWith<$Res> implements $AttendRequestBodyCopyWith<$Res> {
  factory _$AttendRequestBodyCopyWith(_AttendRequestBody value, $Res Function(_AttendRequestBody) _then) = __$AttendRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, String type, String? askedNote
});




}
/// @nodoc
class __$AttendRequestBodyCopyWithImpl<$Res>
    implements _$AttendRequestBodyCopyWith<$Res> {
  __$AttendRequestBodyCopyWithImpl(this._self, this._then);

  final _AttendRequestBody _self;
  final $Res Function(_AttendRequestBody) _then;

/// Create a copy of AttendRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? type = null,Object? askedNote = freezed,}) {
  return _then(_AttendRequestBody(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,askedNote: freezed == askedNote ? _self.askedNote : askedNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
