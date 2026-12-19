// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attend_disagree_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendDisagreeRequestBody implements DiagnosticableTreeMixin {

 String get disagreeNote;
/// Create a copy of AttendDisagreeRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendDisagreeRequestBodyCopyWith<AttendDisagreeRequestBody> get copyWith => _$AttendDisagreeRequestBodyCopyWithImpl<AttendDisagreeRequestBody>(this as AttendDisagreeRequestBody, _$identity);

  /// Serializes this AttendDisagreeRequestBody to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as AttendDisagreeRequestBody;
  properties
    ..add(DiagnosticsProperty('type', 'AttendDisagreeRequestBody'))
    ..add(DiagnosticsProperty('disagreeNote', _this.disagreeNote));
}

@override
bool operator ==(Object other) {
  final _this = this as AttendDisagreeRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendDisagreeRequestBody&&(identical(other.disagreeNote, _this.disagreeNote) || other.disagreeNote == _this.disagreeNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendDisagreeRequestBody;
  return Object.hash(runtimeType,_this.disagreeNote);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as AttendDisagreeRequestBody;
  return 'AttendDisagreeRequestBody(disagreeNote: ${_this.disagreeNote})';
}


}

/// @nodoc
abstract mixin class $AttendDisagreeRequestBodyCopyWith<$Res>  {
  factory $AttendDisagreeRequestBodyCopyWith(AttendDisagreeRequestBody value, $Res Function(AttendDisagreeRequestBody) _then) = _$AttendDisagreeRequestBodyCopyWithImpl;
@useResult
$Res call({
 String disagreeNote
});




}
/// @nodoc
class _$AttendDisagreeRequestBodyCopyWithImpl<$Res>
    implements $AttendDisagreeRequestBodyCopyWith<$Res> {
  _$AttendDisagreeRequestBodyCopyWithImpl(this._self, this._then);

  final AttendDisagreeRequestBody _self;
  final $Res Function(AttendDisagreeRequestBody) _then;

/// Create a copy of AttendDisagreeRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? disagreeNote = null,}) {
  return _then(AttendDisagreeRequestBody(
disagreeNote: null == disagreeNote ? _self.disagreeNote : disagreeNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendDisagreeRequestBody].
extension AttendDisagreeRequestBodyPatterns on AttendDisagreeRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendDisagreeRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendDisagreeRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendDisagreeRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _AttendDisagreeRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendDisagreeRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _AttendDisagreeRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String disagreeNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendDisagreeRequestBody() when $default != null:
return $default(_that.disagreeNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String disagreeNote)  $default,) {final _that = this;
switch (_that) {
case _AttendDisagreeRequestBody():
return $default(_that.disagreeNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String disagreeNote)?  $default,) {final _that = this;
switch (_that) {
case _AttendDisagreeRequestBody() when $default != null:
return $default(_that.disagreeNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendDisagreeRequestBody with DiagnosticableTreeMixin implements AttendDisagreeRequestBody {
  const _AttendDisagreeRequestBody({required this.disagreeNote});
  factory _AttendDisagreeRequestBody.fromJson(Map<String, dynamic> json) => _$AttendDisagreeRequestBodyFromJson(json);

@override final  String disagreeNote;

/// Create a copy of AttendDisagreeRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendDisagreeRequestBodyCopyWith<_AttendDisagreeRequestBody> get copyWith => __$AttendDisagreeRequestBodyCopyWithImpl<_AttendDisagreeRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendDisagreeRequestBodyToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AttendDisagreeRequestBody'))
    ..add(DiagnosticsProperty('disagreeNote', disagreeNote));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendDisagreeRequestBody&&(identical(other.disagreeNote, disagreeNote) || other.disagreeNote == disagreeNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,disagreeNote);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AttendDisagreeRequestBody(disagreeNote: $disagreeNote)';
}


}

/// @nodoc
abstract mixin class _$AttendDisagreeRequestBodyCopyWith<$Res> implements $AttendDisagreeRequestBodyCopyWith<$Res> {
  factory _$AttendDisagreeRequestBodyCopyWith(_AttendDisagreeRequestBody value, $Res Function(_AttendDisagreeRequestBody) _then) = __$AttendDisagreeRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String disagreeNote
});




}
/// @nodoc
class __$AttendDisagreeRequestBodyCopyWithImpl<$Res>
    implements _$AttendDisagreeRequestBodyCopyWith<$Res> {
  __$AttendDisagreeRequestBodyCopyWithImpl(this._self, this._then);

  final _AttendDisagreeRequestBody _self;
  final $Res Function(_AttendDisagreeRequestBody) _then;

/// Create a copy of AttendDisagreeRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? disagreeNote = null,}) {
  return _then(_AttendDisagreeRequestBody(
disagreeNote: null == disagreeNote ? _self.disagreeNote : disagreeNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
