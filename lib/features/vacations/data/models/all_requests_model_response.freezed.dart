// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'all_requests_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllRequestsModelResponse implements DiagnosticableTreeMixin {

 List<VacationRequestModel> get all; List<VacationRequestModel> get pending;
/// Create a copy of AllRequestsModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllRequestsModelResponseCopyWith<AllRequestsModelResponse> get copyWith => _$AllRequestsModelResponseCopyWithImpl<AllRequestsModelResponse>(this as AllRequestsModelResponse, _$identity);

  /// Serializes this AllRequestsModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as AllRequestsModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'AllRequestsModelResponse'))
    ..add(DiagnosticsProperty('all', _this.all))..add(DiagnosticsProperty('pending', _this.pending));
}

@override
bool operator ==(Object other) {
  final _this = this as AllRequestsModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllRequestsModelResponse&&const DeepCollectionEquality().equals(other.all, _this.all)&&const DeepCollectionEquality().equals(other.pending, _this.pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AllRequestsModelResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.all),const DeepCollectionEquality().hash(_this.pending));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as AllRequestsModelResponse;
  return 'AllRequestsModelResponse(all: ${_this.all}, pending: ${_this.pending})';
}


}

/// @nodoc
abstract mixin class $AllRequestsModelResponseCopyWith<$Res>  {
  factory $AllRequestsModelResponseCopyWith(AllRequestsModelResponse value, $Res Function(AllRequestsModelResponse) _then) = _$AllRequestsModelResponseCopyWithImpl;
@useResult
$Res call({
 List<VacationRequestModel> all, List<VacationRequestModel> pending
});




}
/// @nodoc
class _$AllRequestsModelResponseCopyWithImpl<$Res>
    implements $AllRequestsModelResponseCopyWith<$Res> {
  _$AllRequestsModelResponseCopyWithImpl(this._self, this._then);

  final AllRequestsModelResponse _self;
  final $Res Function(AllRequestsModelResponse) _then;

/// Create a copy of AllRequestsModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? all = null,Object? pending = null,}) {
  return _then(AllRequestsModelResponse(
all: null == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as List<VacationRequestModel>,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as List<VacationRequestModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [AllRequestsModelResponse].
extension AllRequestsModelResponsePatterns on AllRequestsModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllRequestsModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllRequestsModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllRequestsModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _AllRequestsModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllRequestsModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AllRequestsModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VacationRequestModel> all,  List<VacationRequestModel> pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllRequestsModelResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VacationRequestModel> all,  List<VacationRequestModel> pending)  $default,) {final _that = this;
switch (_that) {
case _AllRequestsModelResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VacationRequestModel> all,  List<VacationRequestModel> pending)?  $default,) {final _that = this;
switch (_that) {
case _AllRequestsModelResponse() when $default != null:
return $default(_that.all,_that.pending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllRequestsModelResponse with DiagnosticableTreeMixin implements AllRequestsModelResponse {
  const _AllRequestsModelResponse({ List<VacationRequestModel> all = const <VacationRequestModel>[],  List<VacationRequestModel> pending = const <VacationRequestModel>[]}): _all = all,_pending = pending;
  factory _AllRequestsModelResponse.fromJson(Map<String, dynamic> json) => _$AllRequestsModelResponseFromJson(json);

 final  List<VacationRequestModel> _all;
@override@JsonKey() List<VacationRequestModel> get all {
  if (_all is EqualUnmodifiableListView) return _all;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_all);
}

 final  List<VacationRequestModel> _pending;
@override@JsonKey() List<VacationRequestModel> get pending {
  if (_pending is EqualUnmodifiableListView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pending);
}


/// Create a copy of AllRequestsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllRequestsModelResponseCopyWith<_AllRequestsModelResponse> get copyWith => __$AllRequestsModelResponseCopyWithImpl<_AllRequestsModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllRequestsModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AllRequestsModelResponse'))
    ..add(DiagnosticsProperty('all', all))..add(DiagnosticsProperty('pending', pending));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllRequestsModelResponse&&const DeepCollectionEquality().equals(other.all, _all)&&const DeepCollectionEquality().equals(other.pending, _pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_all),const DeepCollectionEquality().hash(_pending));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AllRequestsModelResponse(all: $all, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$AllRequestsModelResponseCopyWith<$Res> implements $AllRequestsModelResponseCopyWith<$Res> {
  factory _$AllRequestsModelResponseCopyWith(_AllRequestsModelResponse value, $Res Function(_AllRequestsModelResponse) _then) = __$AllRequestsModelResponseCopyWithImpl;
@override @useResult
$Res call({
 List<VacationRequestModel> all, List<VacationRequestModel> pending
});




}
/// @nodoc
class __$AllRequestsModelResponseCopyWithImpl<$Res>
    implements _$AllRequestsModelResponseCopyWith<$Res> {
  __$AllRequestsModelResponseCopyWithImpl(this._self, this._then);

  final _AllRequestsModelResponse _self;
  final $Res Function(_AllRequestsModelResponse) _then;

/// Create a copy of AllRequestsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? all = null,Object? pending = null,}) {
  return _then(_AllRequestsModelResponse(
all: null == all ? _self._all : all // ignore: cast_nullable_to_non_nullable
as List<VacationRequestModel>,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<VacationRequestModel>,
  ));
}


}

// dart format on
