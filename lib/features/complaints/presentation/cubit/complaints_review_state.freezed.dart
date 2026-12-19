// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complaints_review_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComplaintsReviewState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintsReviewState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintsReviewState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintsReviewState()';
}


}

/// @nodoc
class $ComplaintsReviewStateCopyWith<$Res>  {
$ComplaintsReviewStateCopyWith(ComplaintsReviewState _, $Res Function(ComplaintsReviewState) __);
}


/// Adds pattern-matching-related methods to [ComplaintsReviewState].
extension ComplaintsReviewStatePatterns on ComplaintsReviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ComplaintsReviewLoading value)?  loading,TResult Function( ComplaintsReviewError value)?  error,TResult Function( ComplaintsReviewLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ComplaintsReviewLoading() when loading != null:
return loading(_that);case ComplaintsReviewError() when error != null:
return error(_that);case ComplaintsReviewLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ComplaintsReviewLoading value)  loading,required TResult Function( ComplaintsReviewError value)  error,required TResult Function( ComplaintsReviewLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case ComplaintsReviewLoading():
return loading(_that);case ComplaintsReviewError():
return error(_that);case ComplaintsReviewLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ComplaintsReviewLoading value)?  loading,TResult? Function( ComplaintsReviewError value)?  error,TResult? Function( ComplaintsReviewLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case ComplaintsReviewLoading() when loading != null:
return loading(_that);case ComplaintsReviewError() when error != null:
return error(_that);case ComplaintsReviewLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  error,TResult Function( AllComplaintsModelResponse complaints)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ComplaintsReviewLoading() when loading != null:
return loading();case ComplaintsReviewError() when error != null:
return error(_that.failure);case ComplaintsReviewLoaded() when loaded != null:
return loaded(_that.complaints);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  error,required TResult Function( AllComplaintsModelResponse complaints)  loaded,}) {final _that = this;
switch (_that) {
case ComplaintsReviewLoading():
return loading();case ComplaintsReviewError():
return error(_that.failure);case ComplaintsReviewLoaded():
return loaded(_that.complaints);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  error,TResult? Function( AllComplaintsModelResponse complaints)?  loaded,}) {final _that = this;
switch (_that) {
case ComplaintsReviewLoading() when loading != null:
return loading();case ComplaintsReviewError() when error != null:
return error(_that.failure);case ComplaintsReviewLoaded() when loaded != null:
return loaded(_that.complaints);case _:
  return null;

}
}

}

/// @nodoc


class ComplaintsReviewLoading with DiagnosticableTreeMixin implements ComplaintsReviewState {
  const ComplaintsReviewLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintsReviewState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintsReviewLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintsReviewState.loading()';
}


}




/// @nodoc


class ComplaintsReviewError with DiagnosticableTreeMixin implements ComplaintsReviewState {
  const ComplaintsReviewError(this.failure);
  

 final  Failure failure;

/// Create a copy of ComplaintsReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintsReviewErrorCopyWith<ComplaintsReviewError> get copyWith => _$ComplaintsReviewErrorCopyWithImpl<ComplaintsReviewError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintsReviewState.error'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintsReviewError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintsReviewState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ComplaintsReviewErrorCopyWith<$Res> implements $ComplaintsReviewStateCopyWith<$Res> {
  factory $ComplaintsReviewErrorCopyWith(ComplaintsReviewError value, $Res Function(ComplaintsReviewError) _then) = _$ComplaintsReviewErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ComplaintsReviewErrorCopyWithImpl<$Res>
    implements $ComplaintsReviewErrorCopyWith<$Res> {
  _$ComplaintsReviewErrorCopyWithImpl(this._self, this._then);

  final ComplaintsReviewError _self;
  final $Res Function(ComplaintsReviewError) _then;

/// Create a copy of ComplaintsReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ComplaintsReviewError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ComplaintsReviewState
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


class ComplaintsReviewLoaded with DiagnosticableTreeMixin implements ComplaintsReviewState {
  const ComplaintsReviewLoaded(this.complaints);
  

 final  AllComplaintsModelResponse complaints;

/// Create a copy of ComplaintsReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintsReviewLoadedCopyWith<ComplaintsReviewLoaded> get copyWith => _$ComplaintsReviewLoadedCopyWithImpl<ComplaintsReviewLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintsReviewState.loaded'))
    ..add(DiagnosticsProperty('complaints', complaints));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintsReviewLoaded&&(identical(other.complaints, complaints) || other.complaints == complaints));
}


@override
int get hashCode {
    return Object.hash(runtimeType,complaints);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintsReviewState.loaded(complaints: $complaints)';
}


}

/// @nodoc
abstract mixin class $ComplaintsReviewLoadedCopyWith<$Res> implements $ComplaintsReviewStateCopyWith<$Res> {
  factory $ComplaintsReviewLoadedCopyWith(ComplaintsReviewLoaded value, $Res Function(ComplaintsReviewLoaded) _then) = _$ComplaintsReviewLoadedCopyWithImpl;
@useResult
$Res call({
 AllComplaintsModelResponse complaints
});


$AllComplaintsModelResponseCopyWith<$Res> get complaints;

}
/// @nodoc
class _$ComplaintsReviewLoadedCopyWithImpl<$Res>
    implements $ComplaintsReviewLoadedCopyWith<$Res> {
  _$ComplaintsReviewLoadedCopyWithImpl(this._self, this._then);

  final ComplaintsReviewLoaded _self;
  final $Res Function(ComplaintsReviewLoaded) _then;

/// Create a copy of ComplaintsReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? complaints = null,}) {
  return _then(ComplaintsReviewLoaded(
null == complaints ? _self.complaints : complaints // ignore: cast_nullable_to_non_nullable
as AllComplaintsModelResponse,
  ));
}

/// Create a copy of ComplaintsReviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllComplaintsModelResponseCopyWith<$Res> get complaints {
  
  return $AllComplaintsModelResponseCopyWith<$Res>(_self.complaints, (value) {
    return _then(_self.copyWith(complaints: value));
  });
}
}

// dart format on
