// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_programs_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncProgramsModelResponse implements DiagnosticableTreeMixin {

@AsString() String? get message;@AsInt() int? get recordsInserted;@AsInt() int? get recordsSkipped;
/// Create a copy of SyncProgramsModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncProgramsModelResponseCopyWith<SyncProgramsModelResponse> get copyWith => _$SyncProgramsModelResponseCopyWithImpl<SyncProgramsModelResponse>(this as SyncProgramsModelResponse, _$identity);

  /// Serializes this SyncProgramsModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as SyncProgramsModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'SyncProgramsModelResponse'))
    ..add(DiagnosticsProperty('message', _this.message))..add(DiagnosticsProperty('recordsInserted', _this.recordsInserted))..add(DiagnosticsProperty('recordsSkipped', _this.recordsSkipped));
}

@override
bool operator ==(Object other) {
  final _this = this as SyncProgramsModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncProgramsModelResponse&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.recordsInserted, _this.recordsInserted) || other.recordsInserted == _this.recordsInserted)&&(identical(other.recordsSkipped, _this.recordsSkipped) || other.recordsSkipped == _this.recordsSkipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncProgramsModelResponse;
  return Object.hash(runtimeType,_this.message,_this.recordsInserted,_this.recordsSkipped);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as SyncProgramsModelResponse;
  return 'SyncProgramsModelResponse(message: ${_this.message}, recordsInserted: ${_this.recordsInserted}, recordsSkipped: ${_this.recordsSkipped})';
}


}

/// @nodoc
abstract mixin class $SyncProgramsModelResponseCopyWith<$Res>  {
  factory $SyncProgramsModelResponseCopyWith(SyncProgramsModelResponse value, $Res Function(SyncProgramsModelResponse) _then) = _$SyncProgramsModelResponseCopyWithImpl;
@useResult
$Res call({
@AsString() String? message,@AsInt() int? recordsInserted,@AsInt() int? recordsSkipped
});




}
/// @nodoc
class _$SyncProgramsModelResponseCopyWithImpl<$Res>
    implements $SyncProgramsModelResponseCopyWith<$Res> {
  _$SyncProgramsModelResponseCopyWithImpl(this._self, this._then);

  final SyncProgramsModelResponse _self;
  final $Res Function(SyncProgramsModelResponse) _then;

/// Create a copy of SyncProgramsModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,Object? recordsInserted = freezed,Object? recordsSkipped = freezed,}) {
  return _then(SyncProgramsModelResponse(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,recordsInserted: freezed == recordsInserted ? _self.recordsInserted : recordsInserted // ignore: cast_nullable_to_non_nullable
as int?,recordsSkipped: freezed == recordsSkipped ? _self.recordsSkipped : recordsSkipped // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncProgramsModelResponse].
extension SyncProgramsModelResponsePatterns on SyncProgramsModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncProgramsModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncProgramsModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncProgramsModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _SyncProgramsModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncProgramsModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SyncProgramsModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? message, @AsInt()  int? recordsInserted, @AsInt()  int? recordsSkipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncProgramsModelResponse() when $default != null:
return $default(_that.message,_that.recordsInserted,_that.recordsSkipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? message, @AsInt()  int? recordsInserted, @AsInt()  int? recordsSkipped)  $default,) {final _that = this;
switch (_that) {
case _SyncProgramsModelResponse():
return $default(_that.message,_that.recordsInserted,_that.recordsSkipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? message, @AsInt()  int? recordsInserted, @AsInt()  int? recordsSkipped)?  $default,) {final _that = this;
switch (_that) {
case _SyncProgramsModelResponse() when $default != null:
return $default(_that.message,_that.recordsInserted,_that.recordsSkipped);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncProgramsModelResponse with DiagnosticableTreeMixin implements SyncProgramsModelResponse {
  const _SyncProgramsModelResponse({@AsString() this.message, @AsInt() this.recordsInserted, @AsInt() this.recordsSkipped});
  factory _SyncProgramsModelResponse.fromJson(Map<String, dynamic> json) => _$SyncProgramsModelResponseFromJson(json);

@override@AsString() final  String? message;
@override@AsInt() final  int? recordsInserted;
@override@AsInt() final  int? recordsSkipped;

/// Create a copy of SyncProgramsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncProgramsModelResponseCopyWith<_SyncProgramsModelResponse> get copyWith => __$SyncProgramsModelResponseCopyWithImpl<_SyncProgramsModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncProgramsModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SyncProgramsModelResponse'))
    ..add(DiagnosticsProperty('message', message))..add(DiagnosticsProperty('recordsInserted', recordsInserted))..add(DiagnosticsProperty('recordsSkipped', recordsSkipped));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncProgramsModelResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.recordsInserted, recordsInserted) || other.recordsInserted == recordsInserted)&&(identical(other.recordsSkipped, recordsSkipped) || other.recordsSkipped == recordsSkipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,message,recordsInserted,recordsSkipped);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SyncProgramsModelResponse(message: $message, recordsInserted: $recordsInserted, recordsSkipped: $recordsSkipped)';
}


}

/// @nodoc
abstract mixin class _$SyncProgramsModelResponseCopyWith<$Res> implements $SyncProgramsModelResponseCopyWith<$Res> {
  factory _$SyncProgramsModelResponseCopyWith(_SyncProgramsModelResponse value, $Res Function(_SyncProgramsModelResponse) _then) = __$SyncProgramsModelResponseCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? message,@AsInt() int? recordsInserted,@AsInt() int? recordsSkipped
});




}
/// @nodoc
class __$SyncProgramsModelResponseCopyWithImpl<$Res>
    implements _$SyncProgramsModelResponseCopyWith<$Res> {
  __$SyncProgramsModelResponseCopyWithImpl(this._self, this._then);

  final _SyncProgramsModelResponse _self;
  final $Res Function(_SyncProgramsModelResponse) _then;

/// Create a copy of SyncProgramsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,Object? recordsInserted = freezed,Object? recordsSkipped = freezed,}) {
  return _then(_SyncProgramsModelResponse(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,recordsInserted: freezed == recordsInserted ? _self.recordsInserted : recordsInserted // ignore: cast_nullable_to_non_nullable
as int?,recordsSkipped: freezed == recordsSkipped ? _self.recordsSkipped : recordsSkipped // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
