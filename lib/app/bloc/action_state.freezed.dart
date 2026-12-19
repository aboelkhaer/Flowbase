// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActionState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ActionState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ActionState()';
}


}

/// @nodoc
class $ActionStateCopyWith<$Res>  {
$ActionStateCopyWith(ActionState _, $Res Function(ActionState) __);
}


/// Adds pattern-matching-related methods to [ActionState].
extension ActionStatePatterns on ActionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ActionIdle value)?  idle,TResult Function( ActionInProgress value)?  inProgress,TResult Function( ActionSucceeded value)?  succeeded,TResult Function( ActionFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ActionIdle() when idle != null:
return idle(_that);case ActionInProgress() when inProgress != null:
return inProgress(_that);case ActionSucceeded() when succeeded != null:
return succeeded(_that);case ActionFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ActionIdle value)  idle,required TResult Function( ActionInProgress value)  inProgress,required TResult Function( ActionSucceeded value)  succeeded,required TResult Function( ActionFailed value)  failed,}){
final _that = this;
switch (_that) {
case ActionIdle():
return idle(_that);case ActionInProgress():
return inProgress(_that);case ActionSucceeded():
return succeeded(_that);case ActionFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ActionIdle value)?  idle,TResult? Function( ActionInProgress value)?  inProgress,TResult? Function( ActionSucceeded value)?  succeeded,TResult? Function( ActionFailed value)?  failed,}){
final _that = this;
switch (_that) {
case ActionIdle() when idle != null:
return idle(_that);case ActionInProgress() when inProgress != null:
return inProgress(_that);case ActionSucceeded() when succeeded != null:
return succeeded(_that);case ActionFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  inProgress,TResult Function( String message)?  succeeded,TResult Function( String message)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ActionIdle() when idle != null:
return idle();case ActionInProgress() when inProgress != null:
return inProgress();case ActionSucceeded() when succeeded != null:
return succeeded(_that.message);case ActionFailed() when failed != null:
return failed(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  inProgress,required TResult Function( String message)  succeeded,required TResult Function( String message)  failed,}) {final _that = this;
switch (_that) {
case ActionIdle():
return idle();case ActionInProgress():
return inProgress();case ActionSucceeded():
return succeeded(_that.message);case ActionFailed():
return failed(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  inProgress,TResult? Function( String message)?  succeeded,TResult? Function( String message)?  failed,}) {final _that = this;
switch (_that) {
case ActionIdle() when idle != null:
return idle();case ActionInProgress() when inProgress != null:
return inProgress();case ActionSucceeded() when succeeded != null:
return succeeded(_that.message);case ActionFailed() when failed != null:
return failed(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ActionIdle with DiagnosticableTreeMixin implements ActionState {
  const ActionIdle();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ActionState.idle'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ActionState.idle()';
}


}




/// @nodoc


class ActionInProgress with DiagnosticableTreeMixin implements ActionState {
  const ActionInProgress();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ActionState.inProgress'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionInProgress);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ActionState.inProgress()';
}


}




/// @nodoc


class ActionSucceeded with DiagnosticableTreeMixin implements ActionState {
  const ActionSucceeded(this.message);
  

 final  String message;

/// Create a copy of ActionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionSucceededCopyWith<ActionSucceeded> get copyWith => _$ActionSucceededCopyWithImpl<ActionSucceeded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ActionState.succeeded'))
    ..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionSucceeded&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ActionState.succeeded(message: $message)';
}


}

/// @nodoc
abstract mixin class $ActionSucceededCopyWith<$Res> implements $ActionStateCopyWith<$Res> {
  factory $ActionSucceededCopyWith(ActionSucceeded value, $Res Function(ActionSucceeded) _then) = _$ActionSucceededCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ActionSucceededCopyWithImpl<$Res>
    implements $ActionSucceededCopyWith<$Res> {
  _$ActionSucceededCopyWithImpl(this._self, this._then);

  final ActionSucceeded _self;
  final $Res Function(ActionSucceeded) _then;

/// Create a copy of ActionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ActionSucceeded(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ActionFailed with DiagnosticableTreeMixin implements ActionState {
  const ActionFailed(this.message);
  

 final  String message;

/// Create a copy of ActionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionFailedCopyWith<ActionFailed> get copyWith => _$ActionFailedCopyWithImpl<ActionFailed>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ActionState.failed'))
    ..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionFailed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ActionState.failed(message: $message)';
}


}

/// @nodoc
abstract mixin class $ActionFailedCopyWith<$Res> implements $ActionStateCopyWith<$Res> {
  factory $ActionFailedCopyWith(ActionFailed value, $Res Function(ActionFailed) _then) = _$ActionFailedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ActionFailedCopyWithImpl<$Res>
    implements $ActionFailedCopyWith<$Res> {
  _$ActionFailedCopyWithImpl(this._self, this._then);

  final ActionFailed _self;
  final $Res Function(ActionFailed) _then;

/// Create a copy of ActionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ActionFailed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
