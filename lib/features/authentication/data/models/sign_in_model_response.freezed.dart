// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_in_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignInModelResponse implements DiagnosticableTreeMixin {

 String? get token; UserModel? get user;
/// Create a copy of SignInModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignInModelResponseCopyWith<SignInModelResponse> get copyWith => _$SignInModelResponseCopyWithImpl<SignInModelResponse>(this as SignInModelResponse, _$identity);

  /// Serializes this SignInModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as SignInModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'SignInModelResponse'))
    ..add(DiagnosticsProperty('token', _this.token))..add(DiagnosticsProperty('user', _this.user));
}

@override
bool operator ==(Object other) {
  final _this = this as SignInModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignInModelResponse&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.user, _this.user) || other.user == _this.user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SignInModelResponse;
  return Object.hash(runtimeType,_this.token,_this.user);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as SignInModelResponse;
  return 'SignInModelResponse(token: ${_this.token}, user: ${_this.user})';
}


}

/// @nodoc
abstract mixin class $SignInModelResponseCopyWith<$Res>  {
  factory $SignInModelResponseCopyWith(SignInModelResponse value, $Res Function(SignInModelResponse) _then) = _$SignInModelResponseCopyWithImpl;
@useResult
$Res call({
 String? token, UserModel? user
});


$UserModelCopyWith<$Res>? get user;

}
/// @nodoc
class _$SignInModelResponseCopyWithImpl<$Res>
    implements $SignInModelResponseCopyWith<$Res> {
  _$SignInModelResponseCopyWithImpl(this._self, this._then);

  final SignInModelResponse _self;
  final $Res Function(SignInModelResponse) _then;

/// Create a copy of SignInModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,Object? user = freezed,}) {
  return _then(SignInModelResponse(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}
/// Create a copy of SignInModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [SignInModelResponse].
extension SignInModelResponsePatterns on SignInModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignInModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignInModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignInModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _SignInModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignInModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SignInModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? token,  UserModel? user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignInModelResponse() when $default != null:
return $default(_that.token,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? token,  UserModel? user)  $default,) {final _that = this;
switch (_that) {
case _SignInModelResponse():
return $default(_that.token,_that.user);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? token,  UserModel? user)?  $default,) {final _that = this;
switch (_that) {
case _SignInModelResponse() when $default != null:
return $default(_that.token,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignInModelResponse with DiagnosticableTreeMixin implements SignInModelResponse {
  const _SignInModelResponse({this.token, this.user});
  factory _SignInModelResponse.fromJson(Map<String, dynamic> json) => _$SignInModelResponseFromJson(json);

@override final  String? token;
@override final  UserModel? user;

/// Create a copy of SignInModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignInModelResponseCopyWith<_SignInModelResponse> get copyWith => __$SignInModelResponseCopyWithImpl<_SignInModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignInModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SignInModelResponse'))
    ..add(DiagnosticsProperty('token', token))..add(DiagnosticsProperty('user', user));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInModelResponse&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,user);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SignInModelResponse(token: $token, user: $user)';
}


}

/// @nodoc
abstract mixin class _$SignInModelResponseCopyWith<$Res> implements $SignInModelResponseCopyWith<$Res> {
  factory _$SignInModelResponseCopyWith(_SignInModelResponse value, $Res Function(_SignInModelResponse) _then) = __$SignInModelResponseCopyWithImpl;
@override @useResult
$Res call({
 String? token, UserModel? user
});


@override $UserModelCopyWith<$Res>? get user;

}
/// @nodoc
class __$SignInModelResponseCopyWithImpl<$Res>
    implements _$SignInModelResponseCopyWith<$Res> {
  __$SignInModelResponseCopyWithImpl(this._self, this._then);

  final _SignInModelResponse _self;
  final $Res Function(_SignInModelResponse) _then;

/// Create a copy of SignInModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? user = freezed,}) {
  return _then(_SignInModelResponse(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}

/// Create a copy of SignInModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
