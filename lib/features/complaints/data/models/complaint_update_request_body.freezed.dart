// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complaint_update_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ComplaintUpdateRequestBody implements DiagnosticableTreeMixin {

 String get status; String get adminNote; String get adminTime;
/// Create a copy of ComplaintUpdateRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintUpdateRequestBodyCopyWith<ComplaintUpdateRequestBody> get copyWith => _$ComplaintUpdateRequestBodyCopyWithImpl<ComplaintUpdateRequestBody>(this as ComplaintUpdateRequestBody, _$identity);

  /// Serializes this ComplaintUpdateRequestBody to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ComplaintUpdateRequestBody;
  properties
    ..add(DiagnosticsProperty('type', 'ComplaintUpdateRequestBody'))
    ..add(DiagnosticsProperty('status', _this.status))..add(DiagnosticsProperty('adminNote', _this.adminNote))..add(DiagnosticsProperty('adminTime', _this.adminTime));
}

@override
bool operator ==(Object other) {
  final _this = this as ComplaintUpdateRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintUpdateRequestBody&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.adminNote, _this.adminNote) || other.adminNote == _this.adminNote)&&(identical(other.adminTime, _this.adminTime) || other.adminTime == _this.adminTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComplaintUpdateRequestBody;
  return Object.hash(runtimeType,_this.status,_this.adminNote,_this.adminTime);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ComplaintUpdateRequestBody;
  return 'ComplaintUpdateRequestBody(status: ${_this.status}, adminNote: ${_this.adminNote}, adminTime: ${_this.adminTime})';
}


}

/// @nodoc
abstract mixin class $ComplaintUpdateRequestBodyCopyWith<$Res>  {
  factory $ComplaintUpdateRequestBodyCopyWith(ComplaintUpdateRequestBody value, $Res Function(ComplaintUpdateRequestBody) _then) = _$ComplaintUpdateRequestBodyCopyWithImpl;
@useResult
$Res call({
 String status, String adminNote, String adminTime
});




}
/// @nodoc
class _$ComplaintUpdateRequestBodyCopyWithImpl<$Res>
    implements $ComplaintUpdateRequestBodyCopyWith<$Res> {
  _$ComplaintUpdateRequestBodyCopyWithImpl(this._self, this._then);

  final ComplaintUpdateRequestBody _self;
  final $Res Function(ComplaintUpdateRequestBody) _then;

/// Create a copy of ComplaintUpdateRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? adminNote = null,Object? adminTime = null,}) {
  return _then(ComplaintUpdateRequestBody(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,adminNote: null == adminNote ? _self.adminNote : adminNote // ignore: cast_nullable_to_non_nullable
as String,adminTime: null == adminTime ? _self.adminTime : adminTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ComplaintUpdateRequestBody].
extension ComplaintUpdateRequestBodyPatterns on ComplaintUpdateRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComplaintUpdateRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComplaintUpdateRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComplaintUpdateRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _ComplaintUpdateRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComplaintUpdateRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _ComplaintUpdateRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  String adminNote,  String adminTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComplaintUpdateRequestBody() when $default != null:
return $default(_that.status,_that.adminNote,_that.adminTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  String adminNote,  String adminTime)  $default,) {final _that = this;
switch (_that) {
case _ComplaintUpdateRequestBody():
return $default(_that.status,_that.adminNote,_that.adminTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  String adminNote,  String adminTime)?  $default,) {final _that = this;
switch (_that) {
case _ComplaintUpdateRequestBody() when $default != null:
return $default(_that.status,_that.adminNote,_that.adminTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ComplaintUpdateRequestBody with DiagnosticableTreeMixin implements ComplaintUpdateRequestBody {
  const _ComplaintUpdateRequestBody({required this.status, required this.adminNote, required this.adminTime});
  factory _ComplaintUpdateRequestBody.fromJson(Map<String, dynamic> json) => _$ComplaintUpdateRequestBodyFromJson(json);

@override final  String status;
@override final  String adminNote;
@override final  String adminTime;

/// Create a copy of ComplaintUpdateRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintUpdateRequestBodyCopyWith<_ComplaintUpdateRequestBody> get copyWith => __$ComplaintUpdateRequestBodyCopyWithImpl<_ComplaintUpdateRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComplaintUpdateRequestBodyToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintUpdateRequestBody'))
    ..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('adminNote', adminNote))..add(DiagnosticsProperty('adminTime', adminTime));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComplaintUpdateRequestBody&&(identical(other.status, status) || other.status == status)&&(identical(other.adminNote, adminNote) || other.adminNote == adminNote)&&(identical(other.adminTime, adminTime) || other.adminTime == adminTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,adminNote,adminTime);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintUpdateRequestBody(status: $status, adminNote: $adminNote, adminTime: $adminTime)';
}


}

/// @nodoc
abstract mixin class _$ComplaintUpdateRequestBodyCopyWith<$Res> implements $ComplaintUpdateRequestBodyCopyWith<$Res> {
  factory _$ComplaintUpdateRequestBodyCopyWith(_ComplaintUpdateRequestBody value, $Res Function(_ComplaintUpdateRequestBody) _then) = __$ComplaintUpdateRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String status, String adminNote, String adminTime
});




}
/// @nodoc
class __$ComplaintUpdateRequestBodyCopyWithImpl<$Res>
    implements _$ComplaintUpdateRequestBodyCopyWith<$Res> {
  __$ComplaintUpdateRequestBodyCopyWithImpl(this._self, this._then);

  final _ComplaintUpdateRequestBody _self;
  final $Res Function(_ComplaintUpdateRequestBody) _then;

/// Create a copy of ComplaintUpdateRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? adminNote = null,Object? adminTime = null,}) {
  return _then(_ComplaintUpdateRequestBody(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,adminNote: null == adminNote ? _self.adminNote : adminNote // ignore: cast_nullable_to_non_nullable
as String,adminTime: null == adminTime ? _self.adminTime : adminTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
