// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'punch_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PunchState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PunchState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PunchState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PunchState()';
}


}

/// @nodoc
class $PunchStateCopyWith<$Res>  {
$PunchStateCopyWith(PunchState _, $Res Function(PunchState) __);
}


/// Adds pattern-matching-related methods to [PunchState].
extension PunchStatePatterns on PunchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PunchLoading value)?  loading,TResult Function( PunchError value)?  error,TResult Function( PunchReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PunchLoading() when loading != null:
return loading(_that);case PunchError() when error != null:
return error(_that);case PunchReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PunchLoading value)  loading,required TResult Function( PunchError value)  error,required TResult Function( PunchReady value)  ready,}){
final _that = this;
switch (_that) {
case PunchLoading():
return loading(_that);case PunchError():
return error(_that);case PunchReady():
return ready(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PunchLoading value)?  loading,TResult? Function( PunchError value)?  error,TResult? Function( PunchReady value)?  ready,}){
final _that = this;
switch (_that) {
case PunchLoading() when loading != null:
return loading(_that);case PunchError() when error != null:
return error(_that);case PunchReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  error,TResult Function( CompanyDataModel day,  PunchAction? busyAction,  PunchFeedback? feedback)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PunchLoading() when loading != null:
return loading();case PunchError() when error != null:
return error(_that.failure);case PunchReady() when ready != null:
return ready(_that.day,_that.busyAction,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  error,required TResult Function( CompanyDataModel day,  PunchAction? busyAction,  PunchFeedback? feedback)  ready,}) {final _that = this;
switch (_that) {
case PunchLoading():
return loading();case PunchError():
return error(_that.failure);case PunchReady():
return ready(_that.day,_that.busyAction,_that.feedback);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  error,TResult? Function( CompanyDataModel day,  PunchAction? busyAction,  PunchFeedback? feedback)?  ready,}) {final _that = this;
switch (_that) {
case PunchLoading() when loading != null:
return loading();case PunchError() when error != null:
return error(_that.failure);case PunchReady() when ready != null:
return ready(_that.day,_that.busyAction,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class PunchLoading with DiagnosticableTreeMixin implements PunchState {
  const PunchLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PunchState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PunchLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PunchState.loading()';
}


}




/// @nodoc


class PunchError with DiagnosticableTreeMixin implements PunchState {
  const PunchError(this.failure);
  

 final  Failure failure;

/// Create a copy of PunchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PunchErrorCopyWith<PunchError> get copyWith => _$PunchErrorCopyWithImpl<PunchError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PunchState.error'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PunchError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PunchState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PunchErrorCopyWith<$Res> implements $PunchStateCopyWith<$Res> {
  factory $PunchErrorCopyWith(PunchError value, $Res Function(PunchError) _then) = _$PunchErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PunchErrorCopyWithImpl<$Res>
    implements $PunchErrorCopyWith<$Res> {
  _$PunchErrorCopyWithImpl(this._self, this._then);

  final PunchError _self;
  final $Res Function(PunchError) _then;

/// Create a copy of PunchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PunchError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of PunchState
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


class PunchReady with DiagnosticableTreeMixin implements PunchState {
  const PunchReady(this.day, {this.busyAction, this.feedback});
  

 final  CompanyDataModel day;
 final  PunchAction? busyAction;
 final  PunchFeedback? feedback;

/// Create a copy of PunchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PunchReadyCopyWith<PunchReady> get copyWith => _$PunchReadyCopyWithImpl<PunchReady>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PunchState.ready'))
    ..add(DiagnosticsProperty('day', day))..add(DiagnosticsProperty('busyAction', busyAction))..add(DiagnosticsProperty('feedback', feedback));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PunchReady&&(identical(other.day, day) || other.day == day)&&(identical(other.busyAction, busyAction) || other.busyAction == busyAction)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,day,busyAction,feedback);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PunchState.ready(day: $day, busyAction: $busyAction, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class $PunchReadyCopyWith<$Res> implements $PunchStateCopyWith<$Res> {
  factory $PunchReadyCopyWith(PunchReady value, $Res Function(PunchReady) _then) = _$PunchReadyCopyWithImpl;
@useResult
$Res call({
 CompanyDataModel day, PunchAction? busyAction, PunchFeedback? feedback
});


$CompanyDataModelCopyWith<$Res> get day;

}
/// @nodoc
class _$PunchReadyCopyWithImpl<$Res>
    implements $PunchReadyCopyWith<$Res> {
  _$PunchReadyCopyWithImpl(this._self, this._then);

  final PunchReady _self;
  final $Res Function(PunchReady) _then;

/// Create a copy of PunchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? day = null,Object? busyAction = freezed,Object? feedback = freezed,}) {
  return _then(PunchReady(
null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as CompanyDataModel,busyAction: freezed == busyAction ? _self.busyAction : busyAction // ignore: cast_nullable_to_non_nullable
as PunchAction?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as PunchFeedback?,
  ));
}

/// Create a copy of PunchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CompanyDataModelCopyWith<$Res> get day {
  
  return $CompanyDataModelCopyWith<$Res>(_self.day, (value) {
    return _then(_self.copyWith(day: value));
  });
}
}

// dart format on
