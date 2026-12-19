// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CompanyDataModel implements DiagnosticableTreeMixin {

@AsDouble() double? get companyLatitude;@AsDouble() double? get companyLongitude;/// Allowed distance from the company, in meters.
@AsDouble() double? get allowedSpace;@AsString() String? get attendTime;@AsString() String? get leaveTime;@AsString() String? get timeWorked;@AsString() String? get sinceClockIn;@AsString() String? get breakIn;@AsString() String? get breakOut;@AsString() String? get breakRound;@AsString() String? get overTimeIn;@AsString() String? get overTimeOut;@AsString() String? get overTimeRound;/// True once today's working hours are complete, which opens overtime.
@AsBool() bool? get overtimeStatus;
/// Create a copy of CompanyDataModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyDataModelCopyWith<CompanyDataModel> get copyWith => _$CompanyDataModelCopyWithImpl<CompanyDataModel>(this as CompanyDataModel, _$identity);

  /// Serializes this CompanyDataModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as CompanyDataModel;
  properties
    ..add(DiagnosticsProperty('type', 'CompanyDataModel'))
    ..add(DiagnosticsProperty('companyLatitude', _this.companyLatitude))..add(DiagnosticsProperty('companyLongitude', _this.companyLongitude))..add(DiagnosticsProperty('allowedSpace', _this.allowedSpace))..add(DiagnosticsProperty('attendTime', _this.attendTime))..add(DiagnosticsProperty('leaveTime', _this.leaveTime))..add(DiagnosticsProperty('timeWorked', _this.timeWorked))..add(DiagnosticsProperty('sinceClockIn', _this.sinceClockIn))..add(DiagnosticsProperty('breakIn', _this.breakIn))..add(DiagnosticsProperty('breakOut', _this.breakOut))..add(DiagnosticsProperty('breakRound', _this.breakRound))..add(DiagnosticsProperty('overTimeIn', _this.overTimeIn))..add(DiagnosticsProperty('overTimeOut', _this.overTimeOut))..add(DiagnosticsProperty('overTimeRound', _this.overTimeRound))..add(DiagnosticsProperty('overtimeStatus', _this.overtimeStatus));
}

@override
bool operator ==(Object other) {
  final _this = this as CompanyDataModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyDataModel&&(identical(other.companyLatitude, _this.companyLatitude) || other.companyLatitude == _this.companyLatitude)&&(identical(other.companyLongitude, _this.companyLongitude) || other.companyLongitude == _this.companyLongitude)&&(identical(other.allowedSpace, _this.allowedSpace) || other.allowedSpace == _this.allowedSpace)&&(identical(other.attendTime, _this.attendTime) || other.attendTime == _this.attendTime)&&(identical(other.leaveTime, _this.leaveTime) || other.leaveTime == _this.leaveTime)&&(identical(other.timeWorked, _this.timeWorked) || other.timeWorked == _this.timeWorked)&&(identical(other.sinceClockIn, _this.sinceClockIn) || other.sinceClockIn == _this.sinceClockIn)&&(identical(other.breakIn, _this.breakIn) || other.breakIn == _this.breakIn)&&(identical(other.breakOut, _this.breakOut) || other.breakOut == _this.breakOut)&&(identical(other.breakRound, _this.breakRound) || other.breakRound == _this.breakRound)&&(identical(other.overTimeIn, _this.overTimeIn) || other.overTimeIn == _this.overTimeIn)&&(identical(other.overTimeOut, _this.overTimeOut) || other.overTimeOut == _this.overTimeOut)&&(identical(other.overTimeRound, _this.overTimeRound) || other.overTimeRound == _this.overTimeRound)&&(identical(other.overtimeStatus, _this.overtimeStatus) || other.overtimeStatus == _this.overtimeStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CompanyDataModel;
  return Object.hash(runtimeType,_this.companyLatitude,_this.companyLongitude,_this.allowedSpace,_this.attendTime,_this.leaveTime,_this.timeWorked,_this.sinceClockIn,_this.breakIn,_this.breakOut,_this.breakRound,_this.overTimeIn,_this.overTimeOut,_this.overTimeRound,_this.overtimeStatus);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as CompanyDataModel;
  return 'CompanyDataModel(companyLatitude: ${_this.companyLatitude}, companyLongitude: ${_this.companyLongitude}, allowedSpace: ${_this.allowedSpace}, attendTime: ${_this.attendTime}, leaveTime: ${_this.leaveTime}, timeWorked: ${_this.timeWorked}, sinceClockIn: ${_this.sinceClockIn}, breakIn: ${_this.breakIn}, breakOut: ${_this.breakOut}, breakRound: ${_this.breakRound}, overTimeIn: ${_this.overTimeIn}, overTimeOut: ${_this.overTimeOut}, overTimeRound: ${_this.overTimeRound}, overtimeStatus: ${_this.overtimeStatus})';
}


}

/// @nodoc
abstract mixin class $CompanyDataModelCopyWith<$Res>  {
  factory $CompanyDataModelCopyWith(CompanyDataModel value, $Res Function(CompanyDataModel) _then) = _$CompanyDataModelCopyWithImpl;
@useResult
$Res call({
@AsDouble() double? companyLatitude,@AsDouble() double? companyLongitude,@AsDouble() double? allowedSpace,@AsString() String? attendTime,@AsString() String? leaveTime,@AsString() String? timeWorked,@AsString() String? sinceClockIn,@AsString() String? breakIn,@AsString() String? breakOut,@AsString() String? breakRound,@AsString() String? overTimeIn,@AsString() String? overTimeOut,@AsString() String? overTimeRound,@AsBool() bool? overtimeStatus
});




}
/// @nodoc
class _$CompanyDataModelCopyWithImpl<$Res>
    implements $CompanyDataModelCopyWith<$Res> {
  _$CompanyDataModelCopyWithImpl(this._self, this._then);

  final CompanyDataModel _self;
  final $Res Function(CompanyDataModel) _then;

/// Create a copy of CompanyDataModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companyLatitude = freezed,Object? companyLongitude = freezed,Object? allowedSpace = freezed,Object? attendTime = freezed,Object? leaveTime = freezed,Object? timeWorked = freezed,Object? sinceClockIn = freezed,Object? breakIn = freezed,Object? breakOut = freezed,Object? breakRound = freezed,Object? overTimeIn = freezed,Object? overTimeOut = freezed,Object? overTimeRound = freezed,Object? overtimeStatus = freezed,}) {
  return _then(CompanyDataModel(
companyLatitude: freezed == companyLatitude ? _self.companyLatitude : companyLatitude // ignore: cast_nullable_to_non_nullable
as double?,companyLongitude: freezed == companyLongitude ? _self.companyLongitude : companyLongitude // ignore: cast_nullable_to_non_nullable
as double?,allowedSpace: freezed == allowedSpace ? _self.allowedSpace : allowedSpace // ignore: cast_nullable_to_non_nullable
as double?,attendTime: freezed == attendTime ? _self.attendTime : attendTime // ignore: cast_nullable_to_non_nullable
as String?,leaveTime: freezed == leaveTime ? _self.leaveTime : leaveTime // ignore: cast_nullable_to_non_nullable
as String?,timeWorked: freezed == timeWorked ? _self.timeWorked : timeWorked // ignore: cast_nullable_to_non_nullable
as String?,sinceClockIn: freezed == sinceClockIn ? _self.sinceClockIn : sinceClockIn // ignore: cast_nullable_to_non_nullable
as String?,breakIn: freezed == breakIn ? _self.breakIn : breakIn // ignore: cast_nullable_to_non_nullable
as String?,breakOut: freezed == breakOut ? _self.breakOut : breakOut // ignore: cast_nullable_to_non_nullable
as String?,breakRound: freezed == breakRound ? _self.breakRound : breakRound // ignore: cast_nullable_to_non_nullable
as String?,overTimeIn: freezed == overTimeIn ? _self.overTimeIn : overTimeIn // ignore: cast_nullable_to_non_nullable
as String?,overTimeOut: freezed == overTimeOut ? _self.overTimeOut : overTimeOut // ignore: cast_nullable_to_non_nullable
as String?,overTimeRound: freezed == overTimeRound ? _self.overTimeRound : overTimeRound // ignore: cast_nullable_to_non_nullable
as String?,overtimeStatus: freezed == overtimeStatus ? _self.overtimeStatus : overtimeStatus // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [CompanyDataModel].
extension CompanyDataModelPatterns on CompanyDataModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompanyDataModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompanyDataModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompanyDataModel value)  $default,){
final _that = this;
switch (_that) {
case _CompanyDataModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompanyDataModel value)?  $default,){
final _that = this;
switch (_that) {
case _CompanyDataModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsDouble()  double? companyLatitude, @AsDouble()  double? companyLongitude, @AsDouble()  double? allowedSpace, @AsString()  String? attendTime, @AsString()  String? leaveTime, @AsString()  String? timeWorked, @AsString()  String? sinceClockIn, @AsString()  String? breakIn, @AsString()  String? breakOut, @AsString()  String? breakRound, @AsString()  String? overTimeIn, @AsString()  String? overTimeOut, @AsString()  String? overTimeRound, @AsBool()  bool? overtimeStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompanyDataModel() when $default != null:
return $default(_that.companyLatitude,_that.companyLongitude,_that.allowedSpace,_that.attendTime,_that.leaveTime,_that.timeWorked,_that.sinceClockIn,_that.breakIn,_that.breakOut,_that.breakRound,_that.overTimeIn,_that.overTimeOut,_that.overTimeRound,_that.overtimeStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsDouble()  double? companyLatitude, @AsDouble()  double? companyLongitude, @AsDouble()  double? allowedSpace, @AsString()  String? attendTime, @AsString()  String? leaveTime, @AsString()  String? timeWorked, @AsString()  String? sinceClockIn, @AsString()  String? breakIn, @AsString()  String? breakOut, @AsString()  String? breakRound, @AsString()  String? overTimeIn, @AsString()  String? overTimeOut, @AsString()  String? overTimeRound, @AsBool()  bool? overtimeStatus)  $default,) {final _that = this;
switch (_that) {
case _CompanyDataModel():
return $default(_that.companyLatitude,_that.companyLongitude,_that.allowedSpace,_that.attendTime,_that.leaveTime,_that.timeWorked,_that.sinceClockIn,_that.breakIn,_that.breakOut,_that.breakRound,_that.overTimeIn,_that.overTimeOut,_that.overTimeRound,_that.overtimeStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsDouble()  double? companyLatitude, @AsDouble()  double? companyLongitude, @AsDouble()  double? allowedSpace, @AsString()  String? attendTime, @AsString()  String? leaveTime, @AsString()  String? timeWorked, @AsString()  String? sinceClockIn, @AsString()  String? breakIn, @AsString()  String? breakOut, @AsString()  String? breakRound, @AsString()  String? overTimeIn, @AsString()  String? overTimeOut, @AsString()  String? overTimeRound, @AsBool()  bool? overtimeStatus)?  $default,) {final _that = this;
switch (_that) {
case _CompanyDataModel() when $default != null:
return $default(_that.companyLatitude,_that.companyLongitude,_that.allowedSpace,_that.attendTime,_that.leaveTime,_that.timeWorked,_that.sinceClockIn,_that.breakIn,_that.breakOut,_that.breakRound,_that.overTimeIn,_that.overTimeOut,_that.overTimeRound,_that.overtimeStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CompanyDataModel extends CompanyDataModel with DiagnosticableTreeMixin {
  const _CompanyDataModel({@AsDouble() this.companyLatitude, @AsDouble() this.companyLongitude, @AsDouble() this.allowedSpace, @AsString() this.attendTime, @AsString() this.leaveTime, @AsString() this.timeWorked, @AsString() this.sinceClockIn, @AsString() this.breakIn, @AsString() this.breakOut, @AsString() this.breakRound, @AsString() this.overTimeIn, @AsString() this.overTimeOut, @AsString() this.overTimeRound, @AsBool() this.overtimeStatus}): super._();
  factory _CompanyDataModel.fromJson(Map<String, dynamic> json) => _$CompanyDataModelFromJson(json);

@override@AsDouble() final  double? companyLatitude;
@override@AsDouble() final  double? companyLongitude;
/// Allowed distance from the company, in meters.
@override@AsDouble() final  double? allowedSpace;
@override@AsString() final  String? attendTime;
@override@AsString() final  String? leaveTime;
@override@AsString() final  String? timeWorked;
@override@AsString() final  String? sinceClockIn;
@override@AsString() final  String? breakIn;
@override@AsString() final  String? breakOut;
@override@AsString() final  String? breakRound;
@override@AsString() final  String? overTimeIn;
@override@AsString() final  String? overTimeOut;
@override@AsString() final  String? overTimeRound;
/// True once today's working hours are complete, which opens overtime.
@override@AsBool() final  bool? overtimeStatus;

/// Create a copy of CompanyDataModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompanyDataModelCopyWith<_CompanyDataModel> get copyWith => __$CompanyDataModelCopyWithImpl<_CompanyDataModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompanyDataModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'CompanyDataModel'))
    ..add(DiagnosticsProperty('companyLatitude', companyLatitude))..add(DiagnosticsProperty('companyLongitude', companyLongitude))..add(DiagnosticsProperty('allowedSpace', allowedSpace))..add(DiagnosticsProperty('attendTime', attendTime))..add(DiagnosticsProperty('leaveTime', leaveTime))..add(DiagnosticsProperty('timeWorked', timeWorked))..add(DiagnosticsProperty('sinceClockIn', sinceClockIn))..add(DiagnosticsProperty('breakIn', breakIn))..add(DiagnosticsProperty('breakOut', breakOut))..add(DiagnosticsProperty('breakRound', breakRound))..add(DiagnosticsProperty('overTimeIn', overTimeIn))..add(DiagnosticsProperty('overTimeOut', overTimeOut))..add(DiagnosticsProperty('overTimeRound', overTimeRound))..add(DiagnosticsProperty('overtimeStatus', overtimeStatus));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompanyDataModel&&(identical(other.companyLatitude, companyLatitude) || other.companyLatitude == companyLatitude)&&(identical(other.companyLongitude, companyLongitude) || other.companyLongitude == companyLongitude)&&(identical(other.allowedSpace, allowedSpace) || other.allowedSpace == allowedSpace)&&(identical(other.attendTime, attendTime) || other.attendTime == attendTime)&&(identical(other.leaveTime, leaveTime) || other.leaveTime == leaveTime)&&(identical(other.timeWorked, timeWorked) || other.timeWorked == timeWorked)&&(identical(other.sinceClockIn, sinceClockIn) || other.sinceClockIn == sinceClockIn)&&(identical(other.breakIn, breakIn) || other.breakIn == breakIn)&&(identical(other.breakOut, breakOut) || other.breakOut == breakOut)&&(identical(other.breakRound, breakRound) || other.breakRound == breakRound)&&(identical(other.overTimeIn, overTimeIn) || other.overTimeIn == overTimeIn)&&(identical(other.overTimeOut, overTimeOut) || other.overTimeOut == overTimeOut)&&(identical(other.overTimeRound, overTimeRound) || other.overTimeRound == overTimeRound)&&(identical(other.overtimeStatus, overtimeStatus) || other.overtimeStatus == overtimeStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,companyLatitude,companyLongitude,allowedSpace,attendTime,leaveTime,timeWorked,sinceClockIn,breakIn,breakOut,breakRound,overTimeIn,overTimeOut,overTimeRound,overtimeStatus);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'CompanyDataModel(companyLatitude: $companyLatitude, companyLongitude: $companyLongitude, allowedSpace: $allowedSpace, attendTime: $attendTime, leaveTime: $leaveTime, timeWorked: $timeWorked, sinceClockIn: $sinceClockIn, breakIn: $breakIn, breakOut: $breakOut, breakRound: $breakRound, overTimeIn: $overTimeIn, overTimeOut: $overTimeOut, overTimeRound: $overTimeRound, overtimeStatus: $overtimeStatus)';
}


}

/// @nodoc
abstract mixin class _$CompanyDataModelCopyWith<$Res> implements $CompanyDataModelCopyWith<$Res> {
  factory _$CompanyDataModelCopyWith(_CompanyDataModel value, $Res Function(_CompanyDataModel) _then) = __$CompanyDataModelCopyWithImpl;
@override @useResult
$Res call({
@AsDouble() double? companyLatitude,@AsDouble() double? companyLongitude,@AsDouble() double? allowedSpace,@AsString() String? attendTime,@AsString() String? leaveTime,@AsString() String? timeWorked,@AsString() String? sinceClockIn,@AsString() String? breakIn,@AsString() String? breakOut,@AsString() String? breakRound,@AsString() String? overTimeIn,@AsString() String? overTimeOut,@AsString() String? overTimeRound,@AsBool() bool? overtimeStatus
});




}
/// @nodoc
class __$CompanyDataModelCopyWithImpl<$Res>
    implements _$CompanyDataModelCopyWith<$Res> {
  __$CompanyDataModelCopyWithImpl(this._self, this._then);

  final _CompanyDataModel _self;
  final $Res Function(_CompanyDataModel) _then;

/// Create a copy of CompanyDataModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companyLatitude = freezed,Object? companyLongitude = freezed,Object? allowedSpace = freezed,Object? attendTime = freezed,Object? leaveTime = freezed,Object? timeWorked = freezed,Object? sinceClockIn = freezed,Object? breakIn = freezed,Object? breakOut = freezed,Object? breakRound = freezed,Object? overTimeIn = freezed,Object? overTimeOut = freezed,Object? overTimeRound = freezed,Object? overtimeStatus = freezed,}) {
  return _then(_CompanyDataModel(
companyLatitude: freezed == companyLatitude ? _self.companyLatitude : companyLatitude // ignore: cast_nullable_to_non_nullable
as double?,companyLongitude: freezed == companyLongitude ? _self.companyLongitude : companyLongitude // ignore: cast_nullable_to_non_nullable
as double?,allowedSpace: freezed == allowedSpace ? _self.allowedSpace : allowedSpace // ignore: cast_nullable_to_non_nullable
as double?,attendTime: freezed == attendTime ? _self.attendTime : attendTime // ignore: cast_nullable_to_non_nullable
as String?,leaveTime: freezed == leaveTime ? _self.leaveTime : leaveTime // ignore: cast_nullable_to_non_nullable
as String?,timeWorked: freezed == timeWorked ? _self.timeWorked : timeWorked // ignore: cast_nullable_to_non_nullable
as String?,sinceClockIn: freezed == sinceClockIn ? _self.sinceClockIn : sinceClockIn // ignore: cast_nullable_to_non_nullable
as String?,breakIn: freezed == breakIn ? _self.breakIn : breakIn // ignore: cast_nullable_to_non_nullable
as String?,breakOut: freezed == breakOut ? _self.breakOut : breakOut // ignore: cast_nullable_to_non_nullable
as String?,breakRound: freezed == breakRound ? _self.breakRound : breakRound // ignore: cast_nullable_to_non_nullable
as String?,overTimeIn: freezed == overTimeIn ? _self.overTimeIn : overTimeIn // ignore: cast_nullable_to_non_nullable
as String?,overTimeOut: freezed == overTimeOut ? _self.overTimeOut : overTimeOut // ignore: cast_nullable_to_non_nullable
as String?,overTimeRound: freezed == overTimeRound ? _self.overTimeRound : overTimeRound // ignore: cast_nullable_to_non_nullable
as String?,overtimeStatus: freezed == overtimeStatus ? _self.overtimeStatus : overtimeStatus // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
