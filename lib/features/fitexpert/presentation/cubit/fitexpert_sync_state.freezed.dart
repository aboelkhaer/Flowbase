// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fitexpert_sync_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FitExpertSyncState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'FitExpertSyncState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FitExpertSyncState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'FitExpertSyncState()';
}


}

/// @nodoc
class $FitExpertSyncStateCopyWith<$Res>  {
$FitExpertSyncStateCopyWith(FitExpertSyncState _, $Res Function(FitExpertSyncState) __);
}


/// Adds pattern-matching-related methods to [FitExpertSyncState].
extension FitExpertSyncStatePatterns on FitExpertSyncState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FitExpertSyncIdle value)?  idle,TResult Function( FitExpertSyncing value)?  syncing,TResult Function( FitExpertSynced value)?  synced,TResult Function( FitExpertSyncFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FitExpertSyncIdle() when idle != null:
return idle(_that);case FitExpertSyncing() when syncing != null:
return syncing(_that);case FitExpertSynced() when synced != null:
return synced(_that);case FitExpertSyncFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FitExpertSyncIdle value)  idle,required TResult Function( FitExpertSyncing value)  syncing,required TResult Function( FitExpertSynced value)  synced,required TResult Function( FitExpertSyncFailed value)  failed,}){
final _that = this;
switch (_that) {
case FitExpertSyncIdle():
return idle(_that);case FitExpertSyncing():
return syncing(_that);case FitExpertSynced():
return synced(_that);case FitExpertSyncFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FitExpertSyncIdle value)?  idle,TResult? Function( FitExpertSyncing value)?  syncing,TResult? Function( FitExpertSynced value)?  synced,TResult? Function( FitExpertSyncFailed value)?  failed,}){
final _that = this;
switch (_that) {
case FitExpertSyncIdle() when idle != null:
return idle(_that);case FitExpertSyncing() when syncing != null:
return syncing(_that);case FitExpertSynced() when synced != null:
return synced(_that);case FitExpertSyncFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  syncing,TResult Function( SyncProgramsModelResponse result,  DateTime syncedAt)?  synced,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FitExpertSyncIdle() when idle != null:
return idle();case FitExpertSyncing() when syncing != null:
return syncing();case FitExpertSynced() when synced != null:
return synced(_that.result,_that.syncedAt);case FitExpertSyncFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  syncing,required TResult Function( SyncProgramsModelResponse result,  DateTime syncedAt)  synced,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case FitExpertSyncIdle():
return idle();case FitExpertSyncing():
return syncing();case FitExpertSynced():
return synced(_that.result,_that.syncedAt);case FitExpertSyncFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  syncing,TResult? Function( SyncProgramsModelResponse result,  DateTime syncedAt)?  synced,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case FitExpertSyncIdle() when idle != null:
return idle();case FitExpertSyncing() when syncing != null:
return syncing();case FitExpertSynced() when synced != null:
return synced(_that.result,_that.syncedAt);case FitExpertSyncFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class FitExpertSyncIdle with DiagnosticableTreeMixin implements FitExpertSyncState {
  const FitExpertSyncIdle();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'FitExpertSyncState.idle'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FitExpertSyncIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'FitExpertSyncState.idle()';
}


}




/// @nodoc


class FitExpertSyncing with DiagnosticableTreeMixin implements FitExpertSyncState {
  const FitExpertSyncing();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'FitExpertSyncState.syncing'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FitExpertSyncing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'FitExpertSyncState.syncing()';
}


}




/// @nodoc


class FitExpertSynced with DiagnosticableTreeMixin implements FitExpertSyncState {
  const FitExpertSynced(this.result, this.syncedAt);
  

 final  SyncProgramsModelResponse result;
 final  DateTime syncedAt;

/// Create a copy of FitExpertSyncState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FitExpertSyncedCopyWith<FitExpertSynced> get copyWith => _$FitExpertSyncedCopyWithImpl<FitExpertSynced>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'FitExpertSyncState.synced'))
    ..add(DiagnosticsProperty('result', result))..add(DiagnosticsProperty('syncedAt', syncedAt));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FitExpertSynced&&(identical(other.result, result) || other.result == result)&&(identical(other.syncedAt, syncedAt) || other.syncedAt == syncedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,result,syncedAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'FitExpertSyncState.synced(result: $result, syncedAt: $syncedAt)';
}


}

/// @nodoc
abstract mixin class $FitExpertSyncedCopyWith<$Res> implements $FitExpertSyncStateCopyWith<$Res> {
  factory $FitExpertSyncedCopyWith(FitExpertSynced value, $Res Function(FitExpertSynced) _then) = _$FitExpertSyncedCopyWithImpl;
@useResult
$Res call({
 SyncProgramsModelResponse result, DateTime syncedAt
});


$SyncProgramsModelResponseCopyWith<$Res> get result;

}
/// @nodoc
class _$FitExpertSyncedCopyWithImpl<$Res>
    implements $FitExpertSyncedCopyWith<$Res> {
  _$FitExpertSyncedCopyWithImpl(this._self, this._then);

  final FitExpertSynced _self;
  final $Res Function(FitExpertSynced) _then;

/// Create a copy of FitExpertSyncState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,Object? syncedAt = null,}) {
  return _then(FitExpertSynced(
null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as SyncProgramsModelResponse,null == syncedAt ? _self.syncedAt : syncedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of FitExpertSyncState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SyncProgramsModelResponseCopyWith<$Res> get result {
  
  return $SyncProgramsModelResponseCopyWith<$Res>(_self.result, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

/// @nodoc


class FitExpertSyncFailed with DiagnosticableTreeMixin implements FitExpertSyncState {
  const FitExpertSyncFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of FitExpertSyncState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FitExpertSyncFailedCopyWith<FitExpertSyncFailed> get copyWith => _$FitExpertSyncFailedCopyWithImpl<FitExpertSyncFailed>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'FitExpertSyncState.failed'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FitExpertSyncFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'FitExpertSyncState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $FitExpertSyncFailedCopyWith<$Res> implements $FitExpertSyncStateCopyWith<$Res> {
  factory $FitExpertSyncFailedCopyWith(FitExpertSyncFailed value, $Res Function(FitExpertSyncFailed) _then) = _$FitExpertSyncFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$FitExpertSyncFailedCopyWithImpl<$Res>
    implements $FitExpertSyncFailedCopyWith<$Res> {
  _$FitExpertSyncFailedCopyWithImpl(this._self, this._then);

  final FitExpertSyncFailed _self;
  final $Res Function(FitExpertSyncFailed) _then;

/// Create a copy of FitExpertSyncState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(FitExpertSyncFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of FitExpertSyncState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
