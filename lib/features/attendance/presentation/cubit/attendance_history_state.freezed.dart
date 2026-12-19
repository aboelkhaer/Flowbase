// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_history_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AttendanceHistoryState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AttendanceHistoryState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AttendanceHistoryState()';
}


}

/// @nodoc
class $AttendanceHistoryStateCopyWith<$Res>  {
$AttendanceHistoryStateCopyWith(AttendanceHistoryState _, $Res Function(AttendanceHistoryState) __);
}


/// Adds pattern-matching-related methods to [AttendanceHistoryState].
extension AttendanceHistoryStatePatterns on AttendanceHistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AttendanceHistoryLoading value)?  loading,TResult Function( AttendanceHistoryLoaded value)?  loaded,TResult Function( AttendanceHistoryError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AttendanceHistoryLoading() when loading != null:
return loading(_that);case AttendanceHistoryLoaded() when loaded != null:
return loaded(_that);case AttendanceHistoryError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AttendanceHistoryLoading value)  loading,required TResult Function( AttendanceHistoryLoaded value)  loaded,required TResult Function( AttendanceHistoryError value)  error,}){
final _that = this;
switch (_that) {
case AttendanceHistoryLoading():
return loading(_that);case AttendanceHistoryLoaded():
return loaded(_that);case AttendanceHistoryError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AttendanceHistoryLoading value)?  loading,TResult? Function( AttendanceHistoryLoaded value)?  loaded,TResult? Function( AttendanceHistoryError value)?  error,}){
final _that = this;
switch (_that) {
case AttendanceHistoryLoading() when loading != null:
return loading(_that);case AttendanceHistoryLoaded() when loaded != null:
return loaded(_that);case AttendanceHistoryError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( AttendanceModelResponse data)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AttendanceHistoryLoading() when loading != null:
return loading();case AttendanceHistoryLoaded() when loaded != null:
return loaded(_that.data);case AttendanceHistoryError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( AttendanceModelResponse data)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case AttendanceHistoryLoading():
return loading();case AttendanceHistoryLoaded():
return loaded(_that.data);case AttendanceHistoryError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( AttendanceModelResponse data)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case AttendanceHistoryLoading() when loading != null:
return loading();case AttendanceHistoryLoaded() when loaded != null:
return loaded(_that.data);case AttendanceHistoryError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AttendanceHistoryLoading with DiagnosticableTreeMixin implements AttendanceHistoryState {
  const AttendanceHistoryLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AttendanceHistoryState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AttendanceHistoryState.loading()';
}


}




/// @nodoc


class AttendanceHistoryLoaded with DiagnosticableTreeMixin implements AttendanceHistoryState {
  const AttendanceHistoryLoaded(this.data);
  

 final  AttendanceModelResponse data;

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceHistoryLoadedCopyWith<AttendanceHistoryLoaded> get copyWith => _$AttendanceHistoryLoadedCopyWithImpl<AttendanceHistoryLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AttendanceHistoryState.loaded'))
    ..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryLoaded&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,data);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AttendanceHistoryState.loaded(data: $data)';
}


}

/// @nodoc
abstract mixin class $AttendanceHistoryLoadedCopyWith<$Res> implements $AttendanceHistoryStateCopyWith<$Res> {
  factory $AttendanceHistoryLoadedCopyWith(AttendanceHistoryLoaded value, $Res Function(AttendanceHistoryLoaded) _then) = _$AttendanceHistoryLoadedCopyWithImpl;
@useResult
$Res call({
 AttendanceModelResponse data
});


$AttendanceModelResponseCopyWith<$Res> get data;

}
/// @nodoc
class _$AttendanceHistoryLoadedCopyWithImpl<$Res>
    implements $AttendanceHistoryLoadedCopyWith<$Res> {
  _$AttendanceHistoryLoadedCopyWithImpl(this._self, this._then);

  final AttendanceHistoryLoaded _self;
  final $Res Function(AttendanceHistoryLoaded) _then;

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(AttendanceHistoryLoaded(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AttendanceModelResponse,
  ));
}

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceModelResponseCopyWith<$Res> get data {
  
  return $AttendanceModelResponseCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class AttendanceHistoryError with DiagnosticableTreeMixin implements AttendanceHistoryState {
  const AttendanceHistoryError(this.failure);
  

 final  Failure failure;

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceHistoryErrorCopyWith<AttendanceHistoryError> get copyWith => _$AttendanceHistoryErrorCopyWithImpl<AttendanceHistoryError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AttendanceHistoryState.error'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AttendanceHistoryState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AttendanceHistoryErrorCopyWith<$Res> implements $AttendanceHistoryStateCopyWith<$Res> {
  factory $AttendanceHistoryErrorCopyWith(AttendanceHistoryError value, $Res Function(AttendanceHistoryError) _then) = _$AttendanceHistoryErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AttendanceHistoryErrorCopyWithImpl<$Res>
    implements $AttendanceHistoryErrorCopyWith<$Res> {
  _$AttendanceHistoryErrorCopyWithImpl(this._self, this._then);

  final AttendanceHistoryError _self;
  final $Res Function(AttendanceHistoryError) _then;

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AttendanceHistoryError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AttendanceHistoryState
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
