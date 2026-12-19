// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'permission_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PermissionModelResponse implements DiagnosticableTreeMixin {

 UserModel? get data;
/// Create a copy of PermissionModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PermissionModelResponseCopyWith<PermissionModelResponse> get copyWith => _$PermissionModelResponseCopyWithImpl<PermissionModelResponse>(this as PermissionModelResponse, _$identity);

  /// Serializes this PermissionModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as PermissionModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'PermissionModelResponse'))
    ..add(DiagnosticsProperty('data', _this.data));
}

@override
bool operator ==(Object other) {
  final _this = this as PermissionModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionModelResponse&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PermissionModelResponse;
  return Object.hash(runtimeType,_this.data);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as PermissionModelResponse;
  return 'PermissionModelResponse(data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $PermissionModelResponseCopyWith<$Res>  {
  factory $PermissionModelResponseCopyWith(PermissionModelResponse value, $Res Function(PermissionModelResponse) _then) = _$PermissionModelResponseCopyWithImpl;
@useResult
$Res call({
 UserModel? data
});


$UserModelCopyWith<$Res>? get data;

}
/// @nodoc
class _$PermissionModelResponseCopyWithImpl<$Res>
    implements $PermissionModelResponseCopyWith<$Res> {
  _$PermissionModelResponseCopyWithImpl(this._self, this._then);

  final PermissionModelResponse _self;
  final $Res Function(PermissionModelResponse) _then;

/// Create a copy of PermissionModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,}) {
  return _then(PermissionModelResponse(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}
/// Create a copy of PermissionModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [PermissionModelResponse].
extension PermissionModelResponsePatterns on PermissionModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PermissionModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PermissionModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PermissionModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _PermissionModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PermissionModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PermissionModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserModel? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PermissionModelResponse() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserModel? data)  $default,) {final _that = this;
switch (_that) {
case _PermissionModelResponse():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserModel? data)?  $default,) {final _that = this;
switch (_that) {
case _PermissionModelResponse() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PermissionModelResponse with DiagnosticableTreeMixin implements PermissionModelResponse {
  const _PermissionModelResponse({this.data});
  factory _PermissionModelResponse.fromJson(Map<String, dynamic> json) => _$PermissionModelResponseFromJson(json);

@override final  UserModel? data;

/// Create a copy of PermissionModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PermissionModelResponseCopyWith<_PermissionModelResponse> get copyWith => __$PermissionModelResponseCopyWithImpl<_PermissionModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PermissionModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PermissionModelResponse'))
    ..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PermissionModelResponse&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,data);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PermissionModelResponse(data: $data)';
}


}

/// @nodoc
abstract mixin class _$PermissionModelResponseCopyWith<$Res> implements $PermissionModelResponseCopyWith<$Res> {
  factory _$PermissionModelResponseCopyWith(_PermissionModelResponse value, $Res Function(_PermissionModelResponse) _then) = __$PermissionModelResponseCopyWithImpl;
@override @useResult
$Res call({
 UserModel? data
});


@override $UserModelCopyWith<$Res>? get data;

}
/// @nodoc
class __$PermissionModelResponseCopyWithImpl<$Res>
    implements _$PermissionModelResponseCopyWith<$Res> {
  __$PermissionModelResponseCopyWithImpl(this._self, this._then);

  final _PermissionModelResponse _self;
  final $Res Function(_PermissionModelResponse) _then;

/// Create a copy of PermissionModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(_PermissionModelResponse(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}

/// Create a copy of PermissionModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
