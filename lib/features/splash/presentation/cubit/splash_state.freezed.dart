// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'splash_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SplashState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SplashState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SplashState()';
}


}

/// @nodoc
class $SplashStateCopyWith<$Res>  {
$SplashStateCopyWith(SplashState _, $Res Function(SplashState) __);
}


/// Adds pattern-matching-related methods to [SplashState].
extension SplashStatePatterns on SplashState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SplashInitial value)?  initial,TResult Function( SplashAuthenticated value)?  authenticated,TResult Function( SplashNeedsOnboarding value)?  needsOnboarding,TResult Function( SplashUnauthenticated value)?  unauthenticated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SplashInitial() when initial != null:
return initial(_that);case SplashAuthenticated() when authenticated != null:
return authenticated(_that);case SplashNeedsOnboarding() when needsOnboarding != null:
return needsOnboarding(_that);case SplashUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SplashInitial value)  initial,required TResult Function( SplashAuthenticated value)  authenticated,required TResult Function( SplashNeedsOnboarding value)  needsOnboarding,required TResult Function( SplashUnauthenticated value)  unauthenticated,}){
final _that = this;
switch (_that) {
case SplashInitial():
return initial(_that);case SplashAuthenticated():
return authenticated(_that);case SplashNeedsOnboarding():
return needsOnboarding(_that);case SplashUnauthenticated():
return unauthenticated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SplashInitial value)?  initial,TResult? Function( SplashAuthenticated value)?  authenticated,TResult? Function( SplashNeedsOnboarding value)?  needsOnboarding,TResult? Function( SplashUnauthenticated value)?  unauthenticated,}){
final _that = this;
switch (_that) {
case SplashInitial() when initial != null:
return initial(_that);case SplashAuthenticated() when authenticated != null:
return authenticated(_that);case SplashNeedsOnboarding() when needsOnboarding != null:
return needsOnboarding(_that);case SplashUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( UserModel user)?  authenticated,TResult Function()?  needsOnboarding,TResult Function( String? message)?  unauthenticated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SplashInitial() when initial != null:
return initial();case SplashAuthenticated() when authenticated != null:
return authenticated(_that.user);case SplashNeedsOnboarding() when needsOnboarding != null:
return needsOnboarding();case SplashUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( UserModel user)  authenticated,required TResult Function()  needsOnboarding,required TResult Function( String? message)  unauthenticated,}) {final _that = this;
switch (_that) {
case SplashInitial():
return initial();case SplashAuthenticated():
return authenticated(_that.user);case SplashNeedsOnboarding():
return needsOnboarding();case SplashUnauthenticated():
return unauthenticated(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( UserModel user)?  authenticated,TResult? Function()?  needsOnboarding,TResult? Function( String? message)?  unauthenticated,}) {final _that = this;
switch (_that) {
case SplashInitial() when initial != null:
return initial();case SplashAuthenticated() when authenticated != null:
return authenticated(_that.user);case SplashNeedsOnboarding() when needsOnboarding != null:
return needsOnboarding();case SplashUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class SplashInitial with DiagnosticableTreeMixin implements SplashState {
  const SplashInitial();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SplashState.initial'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SplashState.initial()';
}


}




/// @nodoc


class SplashAuthenticated with DiagnosticableTreeMixin implements SplashState {
  const SplashAuthenticated(this.user);
  

 final  UserModel user;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashAuthenticatedCopyWith<SplashAuthenticated> get copyWith => _$SplashAuthenticatedCopyWithImpl<SplashAuthenticated>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SplashState.authenticated'))
    ..add(DiagnosticsProperty('user', user));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashAuthenticated&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SplashState.authenticated(user: $user)';
}


}

/// @nodoc
abstract mixin class $SplashAuthenticatedCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory $SplashAuthenticatedCopyWith(SplashAuthenticated value, $Res Function(SplashAuthenticated) _then) = _$SplashAuthenticatedCopyWithImpl;
@useResult
$Res call({
 UserModel user
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$SplashAuthenticatedCopyWithImpl<$Res>
    implements $SplashAuthenticatedCopyWith<$Res> {
  _$SplashAuthenticatedCopyWithImpl(this._self, this._then);

  final SplashAuthenticated _self;
  final $Res Function(SplashAuthenticated) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(SplashAuthenticated(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc


class SplashNeedsOnboarding with DiagnosticableTreeMixin implements SplashState {
  const SplashNeedsOnboarding();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SplashState.needsOnboarding'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashNeedsOnboarding);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SplashState.needsOnboarding()';
}


}




/// @nodoc


class SplashUnauthenticated with DiagnosticableTreeMixin implements SplashState {
  const SplashUnauthenticated({this.message});
  

 final  String? message;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashUnauthenticatedCopyWith<SplashUnauthenticated> get copyWith => _$SplashUnauthenticatedCopyWithImpl<SplashUnauthenticated>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SplashState.unauthenticated'))
    ..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashUnauthenticated&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SplashState.unauthenticated(message: $message)';
}


}

/// @nodoc
abstract mixin class $SplashUnauthenticatedCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory $SplashUnauthenticatedCopyWith(SplashUnauthenticated value, $Res Function(SplashUnauthenticated) _then) = _$SplashUnauthenticatedCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$SplashUnauthenticatedCopyWithImpl<$Res>
    implements $SplashUnauthenticatedCopyWith<$Res> {
  _$SplashUnauthenticatedCopyWithImpl(this._self, this._then);

  final SplashUnauthenticated _self;
  final $Res Function(SplashUnauthenticated) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(SplashUnauthenticated(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
