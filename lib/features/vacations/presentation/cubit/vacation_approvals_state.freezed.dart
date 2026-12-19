// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vacation_approvals_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VacationApprovalsState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationApprovalsState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationApprovalsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationApprovalsState()';
}


}

/// @nodoc
class $VacationApprovalsStateCopyWith<$Res>  {
$VacationApprovalsStateCopyWith(VacationApprovalsState _, $Res Function(VacationApprovalsState) __);
}


/// Adds pattern-matching-related methods to [VacationApprovalsState].
extension VacationApprovalsStatePatterns on VacationApprovalsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VacationApprovalsLoading value)?  loading,TResult Function( VacationApprovalsError value)?  error,TResult Function( VacationApprovalsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VacationApprovalsLoading() when loading != null:
return loading(_that);case VacationApprovalsError() when error != null:
return error(_that);case VacationApprovalsLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VacationApprovalsLoading value)  loading,required TResult Function( VacationApprovalsError value)  error,required TResult Function( VacationApprovalsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case VacationApprovalsLoading():
return loading(_that);case VacationApprovalsError():
return error(_that);case VacationApprovalsLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VacationApprovalsLoading value)?  loading,TResult? Function( VacationApprovalsError value)?  error,TResult? Function( VacationApprovalsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case VacationApprovalsLoading() when loading != null:
return loading(_that);case VacationApprovalsError() when error != null:
return error(_that);case VacationApprovalsLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  error,TResult Function( AllRequestsModelResponse requests,  int? reviewingId,  UiMessage? message)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VacationApprovalsLoading() when loading != null:
return loading();case VacationApprovalsError() when error != null:
return error(_that.failure);case VacationApprovalsLoaded() when loaded != null:
return loaded(_that.requests,_that.reviewingId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  error,required TResult Function( AllRequestsModelResponse requests,  int? reviewingId,  UiMessage? message)  loaded,}) {final _that = this;
switch (_that) {
case VacationApprovalsLoading():
return loading();case VacationApprovalsError():
return error(_that.failure);case VacationApprovalsLoaded():
return loaded(_that.requests,_that.reviewingId,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  error,TResult? Function( AllRequestsModelResponse requests,  int? reviewingId,  UiMessage? message)?  loaded,}) {final _that = this;
switch (_that) {
case VacationApprovalsLoading() when loading != null:
return loading();case VacationApprovalsError() when error != null:
return error(_that.failure);case VacationApprovalsLoaded() when loaded != null:
return loaded(_that.requests,_that.reviewingId,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class VacationApprovalsLoading with DiagnosticableTreeMixin implements VacationApprovalsState {
  const VacationApprovalsLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationApprovalsState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationApprovalsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationApprovalsState.loading()';
}


}




/// @nodoc


class VacationApprovalsError with DiagnosticableTreeMixin implements VacationApprovalsState {
  const VacationApprovalsError(this.failure);
  

 final  Failure failure;

/// Create a copy of VacationApprovalsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationApprovalsErrorCopyWith<VacationApprovalsError> get copyWith => _$VacationApprovalsErrorCopyWithImpl<VacationApprovalsError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationApprovalsState.error'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationApprovalsError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationApprovalsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $VacationApprovalsErrorCopyWith<$Res> implements $VacationApprovalsStateCopyWith<$Res> {
  factory $VacationApprovalsErrorCopyWith(VacationApprovalsError value, $Res Function(VacationApprovalsError) _then) = _$VacationApprovalsErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$VacationApprovalsErrorCopyWithImpl<$Res>
    implements $VacationApprovalsErrorCopyWith<$Res> {
  _$VacationApprovalsErrorCopyWithImpl(this._self, this._then);

  final VacationApprovalsError _self;
  final $Res Function(VacationApprovalsError) _then;

/// Create a copy of VacationApprovalsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(VacationApprovalsError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of VacationApprovalsState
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


class VacationApprovalsLoaded with DiagnosticableTreeMixin implements VacationApprovalsState {
  const VacationApprovalsLoaded(this.requests, {this.reviewingId, this.message});
  

 final  AllRequestsModelResponse requests;
 final  int? reviewingId;
 final  UiMessage? message;

/// Create a copy of VacationApprovalsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationApprovalsLoadedCopyWith<VacationApprovalsLoaded> get copyWith => _$VacationApprovalsLoadedCopyWithImpl<VacationApprovalsLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationApprovalsState.loaded'))
    ..add(DiagnosticsProperty('requests', requests))..add(DiagnosticsProperty('reviewingId', reviewingId))..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationApprovalsLoaded&&(identical(other.requests, requests) || other.requests == requests)&&(identical(other.reviewingId, reviewingId) || other.reviewingId == reviewingId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,requests,reviewingId,message);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationApprovalsState.loaded(requests: $requests, reviewingId: $reviewingId, message: $message)';
}


}

/// @nodoc
abstract mixin class $VacationApprovalsLoadedCopyWith<$Res> implements $VacationApprovalsStateCopyWith<$Res> {
  factory $VacationApprovalsLoadedCopyWith(VacationApprovalsLoaded value, $Res Function(VacationApprovalsLoaded) _then) = _$VacationApprovalsLoadedCopyWithImpl;
@useResult
$Res call({
 AllRequestsModelResponse requests, int? reviewingId, UiMessage? message
});


$AllRequestsModelResponseCopyWith<$Res> get requests;

}
/// @nodoc
class _$VacationApprovalsLoadedCopyWithImpl<$Res>
    implements $VacationApprovalsLoadedCopyWith<$Res> {
  _$VacationApprovalsLoadedCopyWithImpl(this._self, this._then);

  final VacationApprovalsLoaded _self;
  final $Res Function(VacationApprovalsLoaded) _then;

/// Create a copy of VacationApprovalsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requests = null,Object? reviewingId = freezed,Object? message = freezed,}) {
  return _then(VacationApprovalsLoaded(
null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as AllRequestsModelResponse,reviewingId: freezed == reviewingId ? _self.reviewingId : reviewingId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as UiMessage?,
  ));
}

/// Create a copy of VacationApprovalsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllRequestsModelResponseCopyWith<$Res> get requests {
  
  return $AllRequestsModelResponseCopyWith<$Res>(_self.requests, (value) {
    return _then(_self.copyWith(requests: value));
  });
}
}

// dart format on
