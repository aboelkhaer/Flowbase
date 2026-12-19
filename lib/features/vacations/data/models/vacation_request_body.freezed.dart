// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vacation_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VacationRequestBody implements DiagnosticableTreeMixin {

 String get startDate; String? get endDate; String get type; String get note; String? get fromTime; String? get toTime;
/// Create a copy of VacationRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationRequestBodyCopyWith<VacationRequestBody> get copyWith => _$VacationRequestBodyCopyWithImpl<VacationRequestBody>(this as VacationRequestBody, _$identity);

  /// Serializes this VacationRequestBody to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as VacationRequestBody;
  properties
    ..add(DiagnosticsProperty('type', 'VacationRequestBody'))
    ..add(DiagnosticsProperty('startDate', _this.startDate))..add(DiagnosticsProperty('endDate', _this.endDate))..add(DiagnosticsProperty('type', _this.type))..add(DiagnosticsProperty('note', _this.note))..add(DiagnosticsProperty('fromTime', _this.fromTime))..add(DiagnosticsProperty('toTime', _this.toTime));
}

@override
bool operator ==(Object other) {
  final _this = this as VacationRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationRequestBody&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.fromTime, _this.fromTime) || other.fromTime == _this.fromTime)&&(identical(other.toTime, _this.toTime) || other.toTime == _this.toTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VacationRequestBody;
  return Object.hash(runtimeType,_this.startDate,_this.endDate,_this.type,_this.note,_this.fromTime,_this.toTime);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as VacationRequestBody;
  return 'VacationRequestBody(startDate: ${_this.startDate}, endDate: ${_this.endDate}, type: ${_this.type}, note: ${_this.note}, fromTime: ${_this.fromTime}, toTime: ${_this.toTime})';
}


}

/// @nodoc
abstract mixin class $VacationRequestBodyCopyWith<$Res>  {
  factory $VacationRequestBodyCopyWith(VacationRequestBody value, $Res Function(VacationRequestBody) _then) = _$VacationRequestBodyCopyWithImpl;
@useResult
$Res call({
 String startDate, String? endDate, String type, String note, String? fromTime, String? toTime
});




}
/// @nodoc
class _$VacationRequestBodyCopyWithImpl<$Res>
    implements $VacationRequestBodyCopyWith<$Res> {
  _$VacationRequestBodyCopyWithImpl(this._self, this._then);

  final VacationRequestBody _self;
  final $Res Function(VacationRequestBody) _then;

/// Create a copy of VacationRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startDate = null,Object? endDate = freezed,Object? type = null,Object? note = null,Object? fromTime = freezed,Object? toTime = freezed,}) {
  return _then(VacationRequestBody(
startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,fromTime: freezed == fromTime ? _self.fromTime : fromTime // ignore: cast_nullable_to_non_nullable
as String?,toTime: freezed == toTime ? _self.toTime : toTime // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VacationRequestBody].
extension VacationRequestBodyPatterns on VacationRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VacationRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VacationRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VacationRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _VacationRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VacationRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _VacationRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String startDate,  String? endDate,  String type,  String note,  String? fromTime,  String? toTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VacationRequestBody() when $default != null:
return $default(_that.startDate,_that.endDate,_that.type,_that.note,_that.fromTime,_that.toTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String startDate,  String? endDate,  String type,  String note,  String? fromTime,  String? toTime)  $default,) {final _that = this;
switch (_that) {
case _VacationRequestBody():
return $default(_that.startDate,_that.endDate,_that.type,_that.note,_that.fromTime,_that.toTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String startDate,  String? endDate,  String type,  String note,  String? fromTime,  String? toTime)?  $default,) {final _that = this;
switch (_that) {
case _VacationRequestBody() when $default != null:
return $default(_that.startDate,_that.endDate,_that.type,_that.note,_that.fromTime,_that.toTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VacationRequestBody with DiagnosticableTreeMixin implements VacationRequestBody {
  const _VacationRequestBody({required this.startDate, this.endDate, required this.type, required this.note, this.fromTime, this.toTime});
  factory _VacationRequestBody.fromJson(Map<String, dynamic> json) => _$VacationRequestBodyFromJson(json);

@override final  String startDate;
@override final  String? endDate;
@override final  String type;
@override final  String note;
@override final  String? fromTime;
@override final  String? toTime;

/// Create a copy of VacationRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VacationRequestBodyCopyWith<_VacationRequestBody> get copyWith => __$VacationRequestBodyCopyWithImpl<_VacationRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VacationRequestBodyToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationRequestBody'))
    ..add(DiagnosticsProperty('startDate', startDate))..add(DiagnosticsProperty('endDate', endDate))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('note', note))..add(DiagnosticsProperty('fromTime', fromTime))..add(DiagnosticsProperty('toTime', toTime));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VacationRequestBody&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.type, type) || other.type == type)&&(identical(other.note, note) || other.note == note)&&(identical(other.fromTime, fromTime) || other.fromTime == fromTime)&&(identical(other.toTime, toTime) || other.toTime == toTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startDate,endDate,type,note,fromTime,toTime);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationRequestBody(startDate: $startDate, endDate: $endDate, type: $type, note: $note, fromTime: $fromTime, toTime: $toTime)';
}


}

/// @nodoc
abstract mixin class _$VacationRequestBodyCopyWith<$Res> implements $VacationRequestBodyCopyWith<$Res> {
  factory _$VacationRequestBodyCopyWith(_VacationRequestBody value, $Res Function(_VacationRequestBody) _then) = __$VacationRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String startDate, String? endDate, String type, String note, String? fromTime, String? toTime
});




}
/// @nodoc
class __$VacationRequestBodyCopyWithImpl<$Res>
    implements _$VacationRequestBodyCopyWith<$Res> {
  __$VacationRequestBodyCopyWithImpl(this._self, this._then);

  final _VacationRequestBody _self;
  final $Res Function(_VacationRequestBody) _then;

/// Create a copy of VacationRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startDate = null,Object? endDate = freezed,Object? type = null,Object? note = null,Object? fromTime = freezed,Object? toTime = freezed,}) {
  return _then(_VacationRequestBody(
startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,fromTime: freezed == fromTime ? _self.fromTime : fromTime // ignore: cast_nullable_to_non_nullable
as String?,toTime: freezed == toTime ? _self.toTime : toTime // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
