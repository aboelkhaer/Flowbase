// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_in_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignInRequestBody {

 String get email; String get password; String get fcmToken;
/// Create a copy of SignInRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignInRequestBodyCopyWith<SignInRequestBody> get copyWith => _$SignInRequestBodyCopyWithImpl<SignInRequestBody>(this as SignInRequestBody, _$identity);

  /// Serializes this SignInRequestBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SignInRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignInRequestBody&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.fcmToken, _this.fcmToken) || other.fcmToken == _this.fcmToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SignInRequestBody;
  return Object.hash(runtimeType,_this.email,_this.password,_this.fcmToken);
}



}

/// @nodoc
abstract mixin class $SignInRequestBodyCopyWith<$Res>  {
  factory $SignInRequestBodyCopyWith(SignInRequestBody value, $Res Function(SignInRequestBody) _then) = _$SignInRequestBodyCopyWithImpl;
@useResult
$Res call({
 String email, String password, String fcmToken
});




}
/// @nodoc
class _$SignInRequestBodyCopyWithImpl<$Res>
    implements $SignInRequestBodyCopyWith<$Res> {
  _$SignInRequestBodyCopyWithImpl(this._self, this._then);

  final SignInRequestBody _self;
  final $Res Function(SignInRequestBody) _then;

/// Create a copy of SignInRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? password = null,Object? fcmToken = null,}) {
  return _then(SignInRequestBody(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,fcmToken: null == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SignInRequestBody].
extension SignInRequestBodyPatterns on SignInRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignInRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignInRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignInRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _SignInRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignInRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _SignInRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String password,  String fcmToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignInRequestBody() when $default != null:
return $default(_that.email,_that.password,_that.fcmToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String password,  String fcmToken)  $default,) {final _that = this;
switch (_that) {
case _SignInRequestBody():
return $default(_that.email,_that.password,_that.fcmToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String password,  String fcmToken)?  $default,) {final _that = this;
switch (_that) {
case _SignInRequestBody() when $default != null:
return $default(_that.email,_that.password,_that.fcmToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignInRequestBody extends SignInRequestBody {
  const _SignInRequestBody({required this.email, required this.password, required this.fcmToken}): super._();
  factory _SignInRequestBody.fromJson(Map<String, dynamic> json) => _$SignInRequestBodyFromJson(json);

@override final  String email;
@override final  String password;
@override final  String fcmToken;

/// Create a copy of SignInRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignInRequestBodyCopyWith<_SignInRequestBody> get copyWith => __$SignInRequestBodyCopyWithImpl<_SignInRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignInRequestBodyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInRequestBody&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.fcmToken, fcmToken) || other.fcmToken == fcmToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,email,password,fcmToken);
}



}

/// @nodoc
abstract mixin class _$SignInRequestBodyCopyWith<$Res> implements $SignInRequestBodyCopyWith<$Res> {
  factory _$SignInRequestBodyCopyWith(_SignInRequestBody value, $Res Function(_SignInRequestBody) _then) = __$SignInRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String email, String password, String fcmToken
});




}
/// @nodoc
class __$SignInRequestBodyCopyWithImpl<$Res>
    implements _$SignInRequestBodyCopyWith<$Res> {
  __$SignInRequestBodyCopyWithImpl(this._self, this._then);

  final _SignInRequestBody _self;
  final $Res Function(_SignInRequestBody) _then;

/// Create a copy of SignInRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,Object? fcmToken = null,}) {
  return _then(_SignInRequestBody(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,fcmToken: null == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
