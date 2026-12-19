// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complaints_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ComplaintsModelResponse implements DiagnosticableTreeMixin {

 List<ComplaintModel> get data;
/// Create a copy of ComplaintsModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintsModelResponseCopyWith<ComplaintsModelResponse> get copyWith => _$ComplaintsModelResponseCopyWithImpl<ComplaintsModelResponse>(this as ComplaintsModelResponse, _$identity);

  /// Serializes this ComplaintsModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ComplaintsModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'ComplaintsModelResponse'))
    ..add(DiagnosticsProperty('data', _this.data));
}

@override
bool operator ==(Object other) {
  final _this = this as ComplaintsModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintsModelResponse&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComplaintsModelResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ComplaintsModelResponse;
  return 'ComplaintsModelResponse(data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ComplaintsModelResponseCopyWith<$Res>  {
  factory $ComplaintsModelResponseCopyWith(ComplaintsModelResponse value, $Res Function(ComplaintsModelResponse) _then) = _$ComplaintsModelResponseCopyWithImpl;
@useResult
$Res call({
 List<ComplaintModel> data
});




}
/// @nodoc
class _$ComplaintsModelResponseCopyWithImpl<$Res>
    implements $ComplaintsModelResponseCopyWith<$Res> {
  _$ComplaintsModelResponseCopyWithImpl(this._self, this._then);

  final ComplaintsModelResponse _self;
  final $Res Function(ComplaintsModelResponse) _then;

/// Create a copy of ComplaintsModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(ComplaintsModelResponse(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ComplaintModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [ComplaintsModelResponse].
extension ComplaintsModelResponsePatterns on ComplaintsModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComplaintsModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComplaintsModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComplaintsModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _ComplaintsModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComplaintsModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ComplaintsModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ComplaintModel> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComplaintsModelResponse() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ComplaintModel> data)  $default,) {final _that = this;
switch (_that) {
case _ComplaintsModelResponse():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ComplaintModel> data)?  $default,) {final _that = this;
switch (_that) {
case _ComplaintsModelResponse() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ComplaintsModelResponse with DiagnosticableTreeMixin implements ComplaintsModelResponse {
  const _ComplaintsModelResponse({ List<ComplaintModel> data = const <ComplaintModel>[]}): _data = data;
  factory _ComplaintsModelResponse.fromJson(Map<String, dynamic> json) => _$ComplaintsModelResponseFromJson(json);

 final  List<ComplaintModel> _data;
@override@JsonKey() List<ComplaintModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of ComplaintsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintsModelResponseCopyWith<_ComplaintsModelResponse> get copyWith => __$ComplaintsModelResponseCopyWithImpl<_ComplaintsModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComplaintsModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintsModelResponse'))
    ..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComplaintsModelResponse&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintsModelResponse(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ComplaintsModelResponseCopyWith<$Res> implements $ComplaintsModelResponseCopyWith<$Res> {
  factory _$ComplaintsModelResponseCopyWith(_ComplaintsModelResponse value, $Res Function(_ComplaintsModelResponse) _then) = __$ComplaintsModelResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ComplaintModel> data
});




}
/// @nodoc
class __$ComplaintsModelResponseCopyWithImpl<$Res>
    implements _$ComplaintsModelResponseCopyWith<$Res> {
  __$ComplaintsModelResponseCopyWithImpl(this._self, this._then);

  final _ComplaintsModelResponse _self;
  final $Res Function(_ComplaintsModelResponse) _then;

/// Create a copy of ComplaintsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ComplaintsModelResponse(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ComplaintModel>,
  ));
}


}

// dart format on
