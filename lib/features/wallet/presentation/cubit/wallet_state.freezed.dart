// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WalletState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WalletState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WalletState()';
}


}

/// @nodoc
class $WalletStateCopyWith<$Res>  {
$WalletStateCopyWith(WalletState _, $Res Function(WalletState) __);
}


/// Adds pattern-matching-related methods to [WalletState].
extension WalletStatePatterns on WalletState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WalletLoading value)?  loading,TResult Function( WalletError value)?  error,TResult Function( WalletLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WalletLoading() when loading != null:
return loading(_that);case WalletError() when error != null:
return error(_that);case WalletLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WalletLoading value)  loading,required TResult Function( WalletError value)  error,required TResult Function( WalletLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case WalletLoading():
return loading(_that);case WalletError():
return error(_that);case WalletLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WalletLoading value)?  loading,TResult? Function( WalletError value)?  error,TResult? Function( WalletLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case WalletLoading() when loading != null:
return loading(_that);case WalletError() when error != null:
return error(_that);case WalletLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  error,TResult Function( UserWalletModelResponse summary,  WalletDaysModelResponse? days)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WalletLoading() when loading != null:
return loading();case WalletError() when error != null:
return error(_that.failure);case WalletLoaded() when loaded != null:
return loaded(_that.summary,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  error,required TResult Function( UserWalletModelResponse summary,  WalletDaysModelResponse? days)  loaded,}) {final _that = this;
switch (_that) {
case WalletLoading():
return loading();case WalletError():
return error(_that.failure);case WalletLoaded():
return loaded(_that.summary,_that.days);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  error,TResult? Function( UserWalletModelResponse summary,  WalletDaysModelResponse? days)?  loaded,}) {final _that = this;
switch (_that) {
case WalletLoading() when loading != null:
return loading();case WalletError() when error != null:
return error(_that.failure);case WalletLoaded() when loaded != null:
return loaded(_that.summary,_that.days);case _:
  return null;

}
}

}

/// @nodoc


class WalletLoading with DiagnosticableTreeMixin implements WalletState {
  const WalletLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WalletState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WalletState.loading()';
}


}




/// @nodoc


class WalletError with DiagnosticableTreeMixin implements WalletState {
  const WalletError(this.failure);
  

 final  Failure failure;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletErrorCopyWith<WalletError> get copyWith => _$WalletErrorCopyWithImpl<WalletError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WalletState.error'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WalletState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $WalletErrorCopyWith<$Res> implements $WalletStateCopyWith<$Res> {
  factory $WalletErrorCopyWith(WalletError value, $Res Function(WalletError) _then) = _$WalletErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$WalletErrorCopyWithImpl<$Res>
    implements $WalletErrorCopyWith<$Res> {
  _$WalletErrorCopyWithImpl(this._self, this._then);

  final WalletError _self;
  final $Res Function(WalletError) _then;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(WalletError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class WalletLoaded with DiagnosticableTreeMixin implements WalletState {
  const WalletLoaded(this.summary, {this.days});
  

 final  UserWalletModelResponse summary;
 final  WalletDaysModelResponse? days;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletLoadedCopyWith<WalletLoaded> get copyWith => _$WalletLoadedCopyWithImpl<WalletLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WalletState.loaded'))
    ..add(DiagnosticsProperty('summary', summary))..add(DiagnosticsProperty('days', days));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletLoaded&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.days, days) || other.days == days));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary,days);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WalletState.loaded(summary: $summary, days: $days)';
}


}

/// @nodoc
abstract mixin class $WalletLoadedCopyWith<$Res> implements $WalletStateCopyWith<$Res> {
  factory $WalletLoadedCopyWith(WalletLoaded value, $Res Function(WalletLoaded) _then) = _$WalletLoadedCopyWithImpl;
@useResult
$Res call({
 UserWalletModelResponse summary, WalletDaysModelResponse? days
});


$UserWalletModelResponseCopyWith<$Res> get summary;$WalletDaysModelResponseCopyWith<$Res>? get days;

}
/// @nodoc
class _$WalletLoadedCopyWithImpl<$Res>
    implements $WalletLoadedCopyWith<$Res> {
  _$WalletLoadedCopyWithImpl(this._self, this._then);

  final WalletLoaded _self;
  final $Res Function(WalletLoaded) _then;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? days = freezed,}) {
  return _then(WalletLoaded(
null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as UserWalletModelResponse,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as WalletDaysModelResponse?,
  ));
}

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserWalletModelResponseCopyWith<$Res> get summary {
  
  return $UserWalletModelResponseCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletDaysModelResponseCopyWith<$Res>? get days {
    if (_self.days == null) {
    return null;
  }

  return $WalletDaysModelResponseCopyWith<$Res>(_self.days!, (value) {
    return _then(_self.copyWith(days: value));
  });
}
}

// dart format on
