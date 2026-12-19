// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_password_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChangePasswordRequestBody {

 String get currentPassword; String get newPassword; String get newPasswordConfirmation;
/// Create a copy of ChangePasswordRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangePasswordRequestBodyCopyWith<ChangePasswordRequestBody> get copyWith => _$ChangePasswordRequestBodyCopyWithImpl<ChangePasswordRequestBody>(this as ChangePasswordRequestBody, _$identity);

  /// Serializes this ChangePasswordRequestBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangePasswordRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangePasswordRequestBody&&(identical(other.currentPassword, _this.currentPassword) || other.currentPassword == _this.currentPassword)&&(identical(other.newPassword, _this.newPassword) || other.newPassword == _this.newPassword)&&(identical(other.newPasswordConfirmation, _this.newPasswordConfirmation) || other.newPasswordConfirmation == _this.newPasswordConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangePasswordRequestBody;
  return Object.hash(runtimeType,_this.currentPassword,_this.newPassword,_this.newPasswordConfirmation);
}



}

/// @nodoc
abstract mixin class $ChangePasswordRequestBodyCopyWith<$Res>  {
  factory $ChangePasswordRequestBodyCopyWith(ChangePasswordRequestBody value, $Res Function(ChangePasswordRequestBody) _then) = _$ChangePasswordRequestBodyCopyWithImpl;
@useResult
$Res call({
 String currentPassword, String newPassword, String newPasswordConfirmation
});




}
/// @nodoc
class _$ChangePasswordRequestBodyCopyWithImpl<$Res>
    implements $ChangePasswordRequestBodyCopyWith<$Res> {
  _$ChangePasswordRequestBodyCopyWithImpl(this._self, this._then);

  final ChangePasswordRequestBody _self;
  final $Res Function(ChangePasswordRequestBody) _then;

/// Create a copy of ChangePasswordRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPassword = null,Object? newPassword = null,Object? newPasswordConfirmation = null,}) {
  return _then(ChangePasswordRequestBody(
currentPassword: null == currentPassword ? _self.currentPassword : currentPassword // ignore: cast_nullable_to_non_nullable
as String,newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,newPasswordConfirmation: null == newPasswordConfirmation ? _self.newPasswordConfirmation : newPasswordConfirmation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangePasswordRequestBody].
extension ChangePasswordRequestBodyPatterns on ChangePasswordRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangePasswordRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangePasswordRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangePasswordRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _ChangePasswordRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangePasswordRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _ChangePasswordRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currentPassword,  String newPassword,  String newPasswordConfirmation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangePasswordRequestBody() when $default != null:
return $default(_that.currentPassword,_that.newPassword,_that.newPasswordConfirmation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currentPassword,  String newPassword,  String newPasswordConfirmation)  $default,) {final _that = this;
switch (_that) {
case _ChangePasswordRequestBody():
return $default(_that.currentPassword,_that.newPassword,_that.newPasswordConfirmation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currentPassword,  String newPassword,  String newPasswordConfirmation)?  $default,) {final _that = this;
switch (_that) {
case _ChangePasswordRequestBody() when $default != null:
return $default(_that.currentPassword,_that.newPassword,_that.newPasswordConfirmation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangePasswordRequestBody extends ChangePasswordRequestBody {
  const _ChangePasswordRequestBody({required this.currentPassword, required this.newPassword, required this.newPasswordConfirmation}): super._();
  factory _ChangePasswordRequestBody.fromJson(Map<String, dynamic> json) => _$ChangePasswordRequestBodyFromJson(json);

@override final  String currentPassword;
@override final  String newPassword;
@override final  String newPasswordConfirmation;

/// Create a copy of ChangePasswordRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangePasswordRequestBodyCopyWith<_ChangePasswordRequestBody> get copyWith => __$ChangePasswordRequestBodyCopyWithImpl<_ChangePasswordRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangePasswordRequestBodyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangePasswordRequestBody&&(identical(other.currentPassword, currentPassword) || other.currentPassword == currentPassword)&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword)&&(identical(other.newPasswordConfirmation, newPasswordConfirmation) || other.newPasswordConfirmation == newPasswordConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currentPassword,newPassword,newPasswordConfirmation);
}



}

/// @nodoc
abstract mixin class _$ChangePasswordRequestBodyCopyWith<$Res> implements $ChangePasswordRequestBodyCopyWith<$Res> {
  factory _$ChangePasswordRequestBodyCopyWith(_ChangePasswordRequestBody value, $Res Function(_ChangePasswordRequestBody) _then) = __$ChangePasswordRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String currentPassword, String newPassword, String newPasswordConfirmation
});




}
/// @nodoc
class __$ChangePasswordRequestBodyCopyWithImpl<$Res>
    implements _$ChangePasswordRequestBodyCopyWith<$Res> {
  __$ChangePasswordRequestBodyCopyWithImpl(this._self, this._then);

  final _ChangePasswordRequestBody _self;
  final $Res Function(_ChangePasswordRequestBody) _then;

/// Create a copy of ChangePasswordRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPassword = null,Object? newPassword = null,Object? newPasswordConfirmation = null,}) {
  return _then(_ChangePasswordRequestBody(
currentPassword: null == currentPassword ? _self.currentPassword : currentPassword // ignore: cast_nullable_to_non_nullable
as String,newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,newPasswordConfirmation: null == newPasswordConfirmation ? _self.newPasswordConfirmation : newPasswordConfirmation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
