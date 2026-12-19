// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vacations_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VacationsState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationsState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationsState()';
}


}

/// @nodoc
class $VacationsStateCopyWith<$Res>  {
$VacationsStateCopyWith(VacationsState _, $Res Function(VacationsState) __);
}


/// Adds pattern-matching-related methods to [VacationsState].
extension VacationsStatePatterns on VacationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VacationsLoading value)?  loading,TResult Function( VacationsError value)?  error,TResult Function( VacationsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VacationsLoading() when loading != null:
return loading(_that);case VacationsError() when error != null:
return error(_that);case VacationsLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VacationsLoading value)  loading,required TResult Function( VacationsError value)  error,required TResult Function( VacationsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case VacationsLoading():
return loading(_that);case VacationsError():
return error(_that);case VacationsLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VacationsLoading value)?  loading,TResult? Function( VacationsError value)?  error,TResult? Function( VacationsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case VacationsLoading() when loading != null:
return loading(_that);case VacationsError() when error != null:
return error(_that);case VacationsLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  error,TResult Function( VacationsModelResponse vacations,  VacationBalanceModel? balance,  int? deletingId,  bool isAcknowledging,  UiMessage? message)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VacationsLoading() when loading != null:
return loading();case VacationsError() when error != null:
return error(_that.failure);case VacationsLoaded() when loaded != null:
return loaded(_that.vacations,_that.balance,_that.deletingId,_that.isAcknowledging,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  error,required TResult Function( VacationsModelResponse vacations,  VacationBalanceModel? balance,  int? deletingId,  bool isAcknowledging,  UiMessage? message)  loaded,}) {final _that = this;
switch (_that) {
case VacationsLoading():
return loading();case VacationsError():
return error(_that.failure);case VacationsLoaded():
return loaded(_that.vacations,_that.balance,_that.deletingId,_that.isAcknowledging,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  error,TResult? Function( VacationsModelResponse vacations,  VacationBalanceModel? balance,  int? deletingId,  bool isAcknowledging,  UiMessage? message)?  loaded,}) {final _that = this;
switch (_that) {
case VacationsLoading() when loading != null:
return loading();case VacationsError() when error != null:
return error(_that.failure);case VacationsLoaded() when loaded != null:
return loaded(_that.vacations,_that.balance,_that.deletingId,_that.isAcknowledging,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class VacationsLoading with DiagnosticableTreeMixin implements VacationsState {
  const VacationsLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationsState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationsState.loading()';
}


}




/// @nodoc


class VacationsError with DiagnosticableTreeMixin implements VacationsState {
  const VacationsError(this.failure);
  

 final  Failure failure;

/// Create a copy of VacationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationsErrorCopyWith<VacationsError> get copyWith => _$VacationsErrorCopyWithImpl<VacationsError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationsState.error'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationsError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $VacationsErrorCopyWith<$Res> implements $VacationsStateCopyWith<$Res> {
  factory $VacationsErrorCopyWith(VacationsError value, $Res Function(VacationsError) _then) = _$VacationsErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$VacationsErrorCopyWithImpl<$Res>
    implements $VacationsErrorCopyWith<$Res> {
  _$VacationsErrorCopyWithImpl(this._self, this._then);

  final VacationsError _self;
  final $Res Function(VacationsError) _then;

/// Create a copy of VacationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(VacationsError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of VacationsState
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


class VacationsLoaded with DiagnosticableTreeMixin implements VacationsState {
  const VacationsLoaded({required this.vacations, this.balance, this.deletingId, this.isAcknowledging = false, this.message});
  

 final  VacationsModelResponse vacations;
 final  VacationBalanceModel? balance;
 final  int? deletingId;
@JsonKey() final  bool isAcknowledging;
 final  UiMessage? message;

/// Create a copy of VacationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationsLoadedCopyWith<VacationsLoaded> get copyWith => _$VacationsLoadedCopyWithImpl<VacationsLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationsState.loaded'))
    ..add(DiagnosticsProperty('vacations', vacations))..add(DiagnosticsProperty('balance', balance))..add(DiagnosticsProperty('deletingId', deletingId))..add(DiagnosticsProperty('isAcknowledging', isAcknowledging))..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationsLoaded&&(identical(other.vacations, vacations) || other.vacations == vacations)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.deletingId, deletingId) || other.deletingId == deletingId)&&(identical(other.isAcknowledging, isAcknowledging) || other.isAcknowledging == isAcknowledging)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,vacations,balance,deletingId,isAcknowledging,message);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationsState.loaded(vacations: $vacations, balance: $balance, deletingId: $deletingId, isAcknowledging: $isAcknowledging, message: $message)';
}


}

/// @nodoc
abstract mixin class $VacationsLoadedCopyWith<$Res> implements $VacationsStateCopyWith<$Res> {
  factory $VacationsLoadedCopyWith(VacationsLoaded value, $Res Function(VacationsLoaded) _then) = _$VacationsLoadedCopyWithImpl;
@useResult
$Res call({
 VacationsModelResponse vacations, VacationBalanceModel? balance, int? deletingId, bool isAcknowledging, UiMessage? message
});


$VacationsModelResponseCopyWith<$Res> get vacations;$VacationBalanceModelCopyWith<$Res>? get balance;

}
/// @nodoc
class _$VacationsLoadedCopyWithImpl<$Res>
    implements $VacationsLoadedCopyWith<$Res> {
  _$VacationsLoadedCopyWithImpl(this._self, this._then);

  final VacationsLoaded _self;
  final $Res Function(VacationsLoaded) _then;

/// Create a copy of VacationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? vacations = null,Object? balance = freezed,Object? deletingId = freezed,Object? isAcknowledging = null,Object? message = freezed,}) {
  return _then(VacationsLoaded(
vacations: null == vacations ? _self.vacations : vacations // ignore: cast_nullable_to_non_nullable
as VacationsModelResponse,balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as VacationBalanceModel?,deletingId: freezed == deletingId ? _self.deletingId : deletingId // ignore: cast_nullable_to_non_nullable
as int?,isAcknowledging: null == isAcknowledging ? _self.isAcknowledging : isAcknowledging // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as UiMessage?,
  ));
}

/// Create a copy of VacationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VacationsModelResponseCopyWith<$Res> get vacations {
  
  return $VacationsModelResponseCopyWith<$Res>(_self.vacations, (value) {
    return _then(_self.copyWith(vacations: value));
  });
}/// Create a copy of VacationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VacationBalanceModelCopyWith<$Res>? get balance {
    if (_self.balance == null) {
    return null;
  }

  return $VacationBalanceModelCopyWith<$Res>(_self.balance!, (value) {
    return _then(_self.copyWith(balance: value));
  });
}
}

// dart format on
