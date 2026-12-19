// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complaint_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ComplaintRequestBody implements DiagnosticableTreeMixin {

 String get type; String get userNote;
/// Create a copy of ComplaintRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintRequestBodyCopyWith<ComplaintRequestBody> get copyWith => _$ComplaintRequestBodyCopyWithImpl<ComplaintRequestBody>(this as ComplaintRequestBody, _$identity);

  /// Serializes this ComplaintRequestBody to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ComplaintRequestBody;
  properties
    ..add(DiagnosticsProperty('type', 'ComplaintRequestBody'))
    ..add(DiagnosticsProperty('type', _this.type))..add(DiagnosticsProperty('userNote', _this.userNote));
}

@override
bool operator ==(Object other) {
  final _this = this as ComplaintRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintRequestBody&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.userNote, _this.userNote) || other.userNote == _this.userNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComplaintRequestBody;
  return Object.hash(runtimeType,_this.type,_this.userNote);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ComplaintRequestBody;
  return 'ComplaintRequestBody(type: ${_this.type}, userNote: ${_this.userNote})';
}


}

/// @nodoc
abstract mixin class $ComplaintRequestBodyCopyWith<$Res>  {
  factory $ComplaintRequestBodyCopyWith(ComplaintRequestBody value, $Res Function(ComplaintRequestBody) _then) = _$ComplaintRequestBodyCopyWithImpl;
@useResult
$Res call({
 String type, String userNote
});




}
/// @nodoc
class _$ComplaintRequestBodyCopyWithImpl<$Res>
    implements $ComplaintRequestBodyCopyWith<$Res> {
  _$ComplaintRequestBodyCopyWithImpl(this._self, this._then);

  final ComplaintRequestBody _self;
  final $Res Function(ComplaintRequestBody) _then;

/// Create a copy of ComplaintRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? userNote = null,}) {
  return _then(ComplaintRequestBody(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,userNote: null == userNote ? _self.userNote : userNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ComplaintRequestBody].
extension ComplaintRequestBodyPatterns on ComplaintRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComplaintRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComplaintRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComplaintRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _ComplaintRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComplaintRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _ComplaintRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String userNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComplaintRequestBody() when $default != null:
return $default(_that.type,_that.userNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String userNote)  $default,) {final _that = this;
switch (_that) {
case _ComplaintRequestBody():
return $default(_that.type,_that.userNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String userNote)?  $default,) {final _that = this;
switch (_that) {
case _ComplaintRequestBody() when $default != null:
return $default(_that.type,_that.userNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ComplaintRequestBody with DiagnosticableTreeMixin implements ComplaintRequestBody {
  const _ComplaintRequestBody({required this.type, required this.userNote});
  factory _ComplaintRequestBody.fromJson(Map<String, dynamic> json) => _$ComplaintRequestBodyFromJson(json);

@override final  String type;
@override final  String userNote;

/// Create a copy of ComplaintRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintRequestBodyCopyWith<_ComplaintRequestBody> get copyWith => __$ComplaintRequestBodyCopyWithImpl<_ComplaintRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComplaintRequestBodyToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintRequestBody'))
    ..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('userNote', userNote));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComplaintRequestBody&&(identical(other.type, type) || other.type == type)&&(identical(other.userNote, userNote) || other.userNote == userNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,userNote);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintRequestBody(type: $type, userNote: $userNote)';
}


}

/// @nodoc
abstract mixin class _$ComplaintRequestBodyCopyWith<$Res> implements $ComplaintRequestBodyCopyWith<$Res> {
  factory _$ComplaintRequestBodyCopyWith(_ComplaintRequestBody value, $Res Function(_ComplaintRequestBody) _then) = __$ComplaintRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String type, String userNote
});




}
/// @nodoc
class __$ComplaintRequestBodyCopyWithImpl<$Res>
    implements _$ComplaintRequestBodyCopyWith<$Res> {
  __$ComplaintRequestBodyCopyWithImpl(this._self, this._then);

  final _ComplaintRequestBody _self;
  final $Res Function(_ComplaintRequestBody) _then;

/// Create a copy of ComplaintRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? userNote = null,}) {
  return _then(_ComplaintRequestBody(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,userNote: null == userNote ? _self.userNote : userNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
