// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'all_complaints_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllComplaintsModelResponse implements DiagnosticableTreeMixin {

 List<ComplaintModel> get all; List<ComplaintModel> get pending;
/// Create a copy of AllComplaintsModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllComplaintsModelResponseCopyWith<AllComplaintsModelResponse> get copyWith => _$AllComplaintsModelResponseCopyWithImpl<AllComplaintsModelResponse>(this as AllComplaintsModelResponse, _$identity);

  /// Serializes this AllComplaintsModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as AllComplaintsModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'AllComplaintsModelResponse'))
    ..add(DiagnosticsProperty('all', _this.all))..add(DiagnosticsProperty('pending', _this.pending));
}

@override
bool operator ==(Object other) {
  final _this = this as AllComplaintsModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllComplaintsModelResponse&&const DeepCollectionEquality().equals(other.all, _this.all)&&const DeepCollectionEquality().equals(other.pending, _this.pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AllComplaintsModelResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.all),const DeepCollectionEquality().hash(_this.pending));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as AllComplaintsModelResponse;
  return 'AllComplaintsModelResponse(all: ${_this.all}, pending: ${_this.pending})';
}


}

/// @nodoc
abstract mixin class $AllComplaintsModelResponseCopyWith<$Res>  {
  factory $AllComplaintsModelResponseCopyWith(AllComplaintsModelResponse value, $Res Function(AllComplaintsModelResponse) _then) = _$AllComplaintsModelResponseCopyWithImpl;
@useResult
$Res call({
 List<ComplaintModel> all, List<ComplaintModel> pending
});




}
/// @nodoc
class _$AllComplaintsModelResponseCopyWithImpl<$Res>
    implements $AllComplaintsModelResponseCopyWith<$Res> {
  _$AllComplaintsModelResponseCopyWithImpl(this._self, this._then);

  final AllComplaintsModelResponse _self;
  final $Res Function(AllComplaintsModelResponse) _then;

/// Create a copy of AllComplaintsModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? all = null,Object? pending = null,}) {
  return _then(AllComplaintsModelResponse(
all: null == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as List<ComplaintModel>,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as List<ComplaintModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [AllComplaintsModelResponse].
extension AllComplaintsModelResponsePatterns on AllComplaintsModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllComplaintsModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllComplaintsModelResponse() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllComplaintsModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _AllComplaintsModelResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllComplaintsModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AllComplaintsModelResponse() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ComplaintModel> all,  List<ComplaintModel> pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllComplaintsModelResponse() when $default != null:
return $default(_that.all,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ComplaintModel> all,  List<ComplaintModel> pending)  $default,) {final _that = this;
switch (_that) {
case _AllComplaintsModelResponse():
return $default(_that.all,_that.pending);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ComplaintModel> all,  List<ComplaintModel> pending)?  $default,) {final _that = this;
switch (_that) {
case _AllComplaintsModelResponse() when $default != null:
return $default(_that.all,_that.pending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllComplaintsModelResponse with DiagnosticableTreeMixin implements AllComplaintsModelResponse {
  const _AllComplaintsModelResponse({ List<ComplaintModel> all = const <ComplaintModel>[],  List<ComplaintModel> pending = const <ComplaintModel>[]}): _all = all,_pending = pending;
  factory _AllComplaintsModelResponse.fromJson(Map<String, dynamic> json) => _$AllComplaintsModelResponseFromJson(json);

 final  List<ComplaintModel> _all;
@override@JsonKey() List<ComplaintModel> get all {
  if (_all is EqualUnmodifiableListView) return _all;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_all);
}

 final  List<ComplaintModel> _pending;
@override@JsonKey() List<ComplaintModel> get pending {
  if (_pending is EqualUnmodifiableListView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pending);
}


/// Create a copy of AllComplaintsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllComplaintsModelResponseCopyWith<_AllComplaintsModelResponse> get copyWith => __$AllComplaintsModelResponseCopyWithImpl<_AllComplaintsModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllComplaintsModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AllComplaintsModelResponse'))
    ..add(DiagnosticsProperty('all', all))..add(DiagnosticsProperty('pending', pending));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllComplaintsModelResponse&&const DeepCollectionEquality().equals(other.all, _all)&&const DeepCollectionEquality().equals(other.pending, _pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_all),const DeepCollectionEquality().hash(_pending));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AllComplaintsModelResponse(all: $all, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$AllComplaintsModelResponseCopyWith<$Res> implements $AllComplaintsModelResponseCopyWith<$Res> {
  factory _$AllComplaintsModelResponseCopyWith(_AllComplaintsModelResponse value, $Res Function(_AllComplaintsModelResponse) _then) = __$AllComplaintsModelResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ComplaintModel> all, List<ComplaintModel> pending
});




}
/// @nodoc
class __$AllComplaintsModelResponseCopyWithImpl<$Res>
    implements _$AllComplaintsModelResponseCopyWith<$Res> {
  __$AllComplaintsModelResponseCopyWithImpl(this._self, this._then);

  final _AllComplaintsModelResponse _self;
  final $Res Function(_AllComplaintsModelResponse) _then;

/// Create a copy of AllComplaintsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? all = null,Object? pending = null,}) {
  return _then(_AllComplaintsModelResponse(
all: null == all ? _self._all : all // ignore: cast_nullable_to_non_nullable
as List<ComplaintModel>,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<ComplaintModel>,
  ));
}


}

// dart format on
