// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditProfileState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'EditProfileState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'EditProfileState()';
}


}

/// @nodoc
class $EditProfileStateCopyWith<$Res>  {
$EditProfileStateCopyWith(EditProfileState _, $Res Function(EditProfileState) __);
}


/// Adds pattern-matching-related methods to [EditProfileState].
extension EditProfileStatePatterns on EditProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EditProfileLoading value)?  loading,TResult Function( EditProfileLoadFailed value)?  loadFailed,TResult Function( EditProfileEditing value)?  editing,TResult Function( EditProfileSaved value)?  saved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EditProfileLoading() when loading != null:
return loading(_that);case EditProfileLoadFailed() when loadFailed != null:
return loadFailed(_that);case EditProfileEditing() when editing != null:
return editing(_that);case EditProfileSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EditProfileLoading value)  loading,required TResult Function( EditProfileLoadFailed value)  loadFailed,required TResult Function( EditProfileEditing value)  editing,required TResult Function( EditProfileSaved value)  saved,}){
final _that = this;
switch (_that) {
case EditProfileLoading():
return loading(_that);case EditProfileLoadFailed():
return loadFailed(_that);case EditProfileEditing():
return editing(_that);case EditProfileSaved():
return saved(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EditProfileLoading value)?  loading,TResult? Function( EditProfileLoadFailed value)?  loadFailed,TResult? Function( EditProfileEditing value)?  editing,TResult? Function( EditProfileSaved value)?  saved,}){
final _that = this;
switch (_that) {
case EditProfileLoading() when loading != null:
return loading(_that);case EditProfileLoadFailed() when loadFailed != null:
return loadFailed(_that);case EditProfileEditing() when editing != null:
return editing(_that);case EditProfileSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  loadFailed,TResult Function( PersonalInformationModelResponse information,  bool isSaving,  String? saveError)?  editing,TResult Function( String message)?  saved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EditProfileLoading() when loading != null:
return loading();case EditProfileLoadFailed() when loadFailed != null:
return loadFailed(_that.failure);case EditProfileEditing() when editing != null:
return editing(_that.information,_that.isSaving,_that.saveError);case EditProfileSaved() when saved != null:
return saved(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  loadFailed,required TResult Function( PersonalInformationModelResponse information,  bool isSaving,  String? saveError)  editing,required TResult Function( String message)  saved,}) {final _that = this;
switch (_that) {
case EditProfileLoading():
return loading();case EditProfileLoadFailed():
return loadFailed(_that.failure);case EditProfileEditing():
return editing(_that.information,_that.isSaving,_that.saveError);case EditProfileSaved():
return saved(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  loadFailed,TResult? Function( PersonalInformationModelResponse information,  bool isSaving,  String? saveError)?  editing,TResult? Function( String message)?  saved,}) {final _that = this;
switch (_that) {
case EditProfileLoading() when loading != null:
return loading();case EditProfileLoadFailed() when loadFailed != null:
return loadFailed(_that.failure);case EditProfileEditing() when editing != null:
return editing(_that.information,_that.isSaving,_that.saveError);case EditProfileSaved() when saved != null:
return saved(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class EditProfileLoading with DiagnosticableTreeMixin implements EditProfileState {
  const EditProfileLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'EditProfileState.loading'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditProfileLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'EditProfileState.loading()';
}


}




/// @nodoc


class EditProfileLoadFailed with DiagnosticableTreeMixin implements EditProfileState {
  const EditProfileLoadFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditProfileLoadFailedCopyWith<EditProfileLoadFailed> get copyWith => _$EditProfileLoadFailedCopyWithImpl<EditProfileLoadFailed>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'EditProfileState.loadFailed'))
    ..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditProfileLoadFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'EditProfileState.loadFailed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $EditProfileLoadFailedCopyWith<$Res> implements $EditProfileStateCopyWith<$Res> {
  factory $EditProfileLoadFailedCopyWith(EditProfileLoadFailed value, $Res Function(EditProfileLoadFailed) _then) = _$EditProfileLoadFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$EditProfileLoadFailedCopyWithImpl<$Res>
    implements $EditProfileLoadFailedCopyWith<$Res> {
  _$EditProfileLoadFailedCopyWithImpl(this._self, this._then);

  final EditProfileLoadFailed _self;
  final $Res Function(EditProfileLoadFailed) _then;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(EditProfileLoadFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of EditProfileState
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


class EditProfileEditing with DiagnosticableTreeMixin implements EditProfileState {
  const EditProfileEditing(this.information, {this.isSaving = false, this.saveError});
  

 final  PersonalInformationModelResponse information;
@JsonKey() final  bool isSaving;
 final  String? saveError;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditProfileEditingCopyWith<EditProfileEditing> get copyWith => _$EditProfileEditingCopyWithImpl<EditProfileEditing>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'EditProfileState.editing'))
    ..add(DiagnosticsProperty('information', information))..add(DiagnosticsProperty('isSaving', isSaving))..add(DiagnosticsProperty('saveError', saveError));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditProfileEditing&&(identical(other.information, information) || other.information == information)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.saveError, saveError) || other.saveError == saveError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,information,isSaving,saveError);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'EditProfileState.editing(information: $information, isSaving: $isSaving, saveError: $saveError)';
}


}

/// @nodoc
abstract mixin class $EditProfileEditingCopyWith<$Res> implements $EditProfileStateCopyWith<$Res> {
  factory $EditProfileEditingCopyWith(EditProfileEditing value, $Res Function(EditProfileEditing) _then) = _$EditProfileEditingCopyWithImpl;
@useResult
$Res call({
 PersonalInformationModelResponse information, bool isSaving, String? saveError
});


$PersonalInformationModelResponseCopyWith<$Res> get information;

}
/// @nodoc
class _$EditProfileEditingCopyWithImpl<$Res>
    implements $EditProfileEditingCopyWith<$Res> {
  _$EditProfileEditingCopyWithImpl(this._self, this._then);

  final EditProfileEditing _self;
  final $Res Function(EditProfileEditing) _then;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? information = null,Object? isSaving = null,Object? saveError = freezed,}) {
  return _then(EditProfileEditing(
null == information ? _self.information : information // ignore: cast_nullable_to_non_nullable
as PersonalInformationModelResponse,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,saveError: freezed == saveError ? _self.saveError : saveError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalInformationModelResponseCopyWith<$Res> get information {
  
  return $PersonalInformationModelResponseCopyWith<$Res>(_self.information, (value) {
    return _then(_self.copyWith(information: value));
  });
}
}

/// @nodoc


class EditProfileSaved with DiagnosticableTreeMixin implements EditProfileState {
  const EditProfileSaved(this.message);
  

 final  String message;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditProfileSavedCopyWith<EditProfileSaved> get copyWith => _$EditProfileSavedCopyWithImpl<EditProfileSaved>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'EditProfileState.saved'))
    ..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditProfileSaved&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'EditProfileState.saved(message: $message)';
}


}

/// @nodoc
abstract mixin class $EditProfileSavedCopyWith<$Res> implements $EditProfileStateCopyWith<$Res> {
  factory $EditProfileSavedCopyWith(EditProfileSaved value, $Res Function(EditProfileSaved) _then) = _$EditProfileSavedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$EditProfileSavedCopyWithImpl<$Res>
    implements $EditProfileSavedCopyWith<$Res> {
  _$EditProfileSavedCopyWithImpl(this._self, this._then);

  final EditProfileSaved _self;
  final $Res Function(EditProfileSaved) _then;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(EditProfileSaved(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
