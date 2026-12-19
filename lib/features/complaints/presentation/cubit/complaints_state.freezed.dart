// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complaints_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComplaintsState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintsState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintsState()';
}


}

/// @nodoc
class $ComplaintsStateCopyWith<$Res>  {
$ComplaintsStateCopyWith(ComplaintsState _, $Res Function(ComplaintsState) __);
}


/// Adds pattern-matching-related methods to [ComplaintsState].
extension ComplaintsStatePatterns on ComplaintsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ComplaintsLoading value)?  loading,TResult Function( ComplaintsError value)?  error,TResult Function( ComplaintsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ComplaintsLoading() when loading != null:
return loading(_that);case ComplaintsError() when error != null:
return error(_that);case ComplaintsLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ComplaintsLoading value)  loading,required TResult Function( ComplaintsError value)  error,required TResult Function( ComplaintsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case ComplaintsLoading():
return loading(_that);case ComplaintsError():
return error(_that);case ComplaintsLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ComplaintsLoading value)?  loading,TResult? Function( ComplaintsError value)?  error,TResult? Function( ComplaintsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case ComplaintsLoading() when loading != null:
return loading(_that);case ComplaintsError() when error != null:
return error(_that);case ComplaintsLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  error,TResult Function( List<ComplaintModel> complaints)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ComplaintsLoading() when loading != null:
return loading();case ComplaintsError() when error != null:
return error(_that.failure);case ComplaintsLoaded() when loaded != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  error,required TResult Function( List<ComplaintModel> complaints)  loaded,}) {final _that = this;
switch (_that) {
case ComplaintsLoading():
return loading();case ComplaintsError():
return error(_that.failure);case ComplaintsLoaded():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  error,TResult? Function( List<ComplaintModel> complaints)?  loaded,}) {final _that = this;
switch (_that) {
case ComplaintsLoading() when loading != null:
return loading();case ComplaintsError() when error != null:
return error(_that.failure);case ComplaintsLoaded() when loaded != null:
return loaded(_that.complaints);case _:
  return null;

}
}

}

/// @nodoc


class ComplaintsLoading with DiagnosticableTreeMixin implements ComplaintsState {
  const ComplaintsLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintsState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintsState.loading()';
}


}




/// @nodoc


class ComplaintsError with DiagnosticableTreeMixin implements ComplaintsState {
  const ComplaintsError(this.failure);
  

 final  Failure failure;

/// Create a copy of ComplaintsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintsErrorCopyWith<ComplaintsError> get copyWith => _$ComplaintsErrorCopyWithImpl<ComplaintsError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintsState.error'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintsError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ComplaintsErrorCopyWith<$Res> implements $ComplaintsStateCopyWith<$Res> {
  factory $ComplaintsErrorCopyWith(ComplaintsError value, $Res Function(ComplaintsError) _then) = _$ComplaintsErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ComplaintsErrorCopyWithImpl<$Res>
    implements $ComplaintsErrorCopyWith<$Res> {
  _$ComplaintsErrorCopyWithImpl(this._self, this._then);

  final ComplaintsError _self;
  final $Res Function(ComplaintsError) _then;

/// Create a copy of ComplaintsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ComplaintsError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ComplaintsState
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


class ComplaintsLoaded with DiagnosticableTreeMixin implements ComplaintsState {
  const ComplaintsLoaded( List<ComplaintModel> complaints): _complaints = complaints;
  

 final  List<ComplaintModel> _complaints;
 List<ComplaintModel> get complaints {
  if (_complaints is EqualUnmodifiableListView) return _complaints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_complaints);
}


/// Create a copy of ComplaintsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintsLoadedCopyWith<ComplaintsLoaded> get copyWith => _$ComplaintsLoadedCopyWithImpl<ComplaintsLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintsState.loaded'))
    ..add(DiagnosticsProperty('complaints', complaints));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintsLoaded&&const DeepCollectionEquality().equals(other.complaints, _complaints));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_complaints));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintsState.loaded(complaints: $complaints)';
}


}

/// @nodoc
abstract mixin class $ComplaintsLoadedCopyWith<$Res> implements $ComplaintsStateCopyWith<$Res> {
  factory $ComplaintsLoadedCopyWith(ComplaintsLoaded value, $Res Function(ComplaintsLoaded) _then) = _$ComplaintsLoadedCopyWithImpl;
@useResult
$Res call({
 List<ComplaintModel> complaints
});




}
/// @nodoc
class _$ComplaintsLoadedCopyWithImpl<$Res>
    implements $ComplaintsLoadedCopyWith<$Res> {
  _$ComplaintsLoadedCopyWithImpl(this._self, this._then);

  final ComplaintsLoaded _self;
  final $Res Function(ComplaintsLoaded) _then;

/// Create a copy of ComplaintsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? complaints = null,}) {
  return _then(ComplaintsLoaded(
null == complaints ? _self._complaints : complaints // ignore: cast_nullable_to_non_nullable
as List<ComplaintModel>,
  ));
}


}

// dart format on
