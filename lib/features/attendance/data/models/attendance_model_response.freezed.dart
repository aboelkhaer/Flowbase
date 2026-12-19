// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceModelResponse implements DiagnosticableTreeMixin {

@AsString() String? get percentage;@JsonKey(readValue: _readRecords) List<AttendanceRecordModel> get records;
/// Create a copy of AttendanceModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceModelResponseCopyWith<AttendanceModelResponse> get copyWith => _$AttendanceModelResponseCopyWithImpl<AttendanceModelResponse>(this as AttendanceModelResponse, _$identity);

  /// Serializes this AttendanceModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as AttendanceModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'AttendanceModelResponse'))
    ..add(DiagnosticsProperty('percentage', _this.percentage))..add(DiagnosticsProperty('records', _this.records));
}

@override
bool operator ==(Object other) {
  final _this = this as AttendanceModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceModelResponse&&(identical(other.percentage, _this.percentage) || other.percentage == _this.percentage)&&const DeepCollectionEquality().equals(other.records, _this.records));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceModelResponse;
  return Object.hash(runtimeType,_this.percentage,const DeepCollectionEquality().hash(_this.records));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as AttendanceModelResponse;
  return 'AttendanceModelResponse(percentage: ${_this.percentage}, records: ${_this.records})';
}


}

/// @nodoc
abstract mixin class $AttendanceModelResponseCopyWith<$Res>  {
  factory $AttendanceModelResponseCopyWith(AttendanceModelResponse value, $Res Function(AttendanceModelResponse) _then) = _$AttendanceModelResponseCopyWithImpl;
@useResult
$Res call({
@AsString() String? percentage,@JsonKey(readValue: _readRecords) List<AttendanceRecordModel> records
});




}
/// @nodoc
class _$AttendanceModelResponseCopyWithImpl<$Res>
    implements $AttendanceModelResponseCopyWith<$Res> {
  _$AttendanceModelResponseCopyWithImpl(this._self, this._then);

  final AttendanceModelResponse _self;
  final $Res Function(AttendanceModelResponse) _then;

/// Create a copy of AttendanceModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? percentage = freezed,Object? records = null,}) {
  return _then(AttendanceModelResponse(
percentage: freezed == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as String?,records: null == records ? _self.records : records // ignore: cast_nullable_to_non_nullable
as List<AttendanceRecordModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceModelResponse].
extension AttendanceModelResponsePatterns on AttendanceModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? percentage, @JsonKey(readValue: _readRecords)  List<AttendanceRecordModel> records)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceModelResponse() when $default != null:
return $default(_that.percentage,_that.records);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? percentage, @JsonKey(readValue: _readRecords)  List<AttendanceRecordModel> records)  $default,) {final _that = this;
switch (_that) {
case _AttendanceModelResponse():
return $default(_that.percentage,_that.records);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? percentage, @JsonKey(readValue: _readRecords)  List<AttendanceRecordModel> records)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceModelResponse() when $default != null:
return $default(_that.percentage,_that.records);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceModelResponse with DiagnosticableTreeMixin implements AttendanceModelResponse {
  const _AttendanceModelResponse({@AsString() this.percentage, @JsonKey(readValue: _readRecords)  List<AttendanceRecordModel> records = const <AttendanceRecordModel>[]}): _records = records;
  factory _AttendanceModelResponse.fromJson(Map<String, dynamic> json) => _$AttendanceModelResponseFromJson(json);

@override@AsString() final  String? percentage;
 final  List<AttendanceRecordModel> _records;
@override@JsonKey(readValue: _readRecords) List<AttendanceRecordModel> get records {
  if (_records is EqualUnmodifiableListView) return _records;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_records);
}


/// Create a copy of AttendanceModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceModelResponseCopyWith<_AttendanceModelResponse> get copyWith => __$AttendanceModelResponseCopyWithImpl<_AttendanceModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AttendanceModelResponse'))
    ..add(DiagnosticsProperty('percentage', percentage))..add(DiagnosticsProperty('records', records));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceModelResponse&&(identical(other.percentage, percentage) || other.percentage == percentage)&&const DeepCollectionEquality().equals(other.records, _records));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,percentage,const DeepCollectionEquality().hash(_records));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AttendanceModelResponse(percentage: $percentage, records: $records)';
}


}

/// @nodoc
abstract mixin class _$AttendanceModelResponseCopyWith<$Res> implements $AttendanceModelResponseCopyWith<$Res> {
  factory _$AttendanceModelResponseCopyWith(_AttendanceModelResponse value, $Res Function(_AttendanceModelResponse) _then) = __$AttendanceModelResponseCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? percentage,@JsonKey(readValue: _readRecords) List<AttendanceRecordModel> records
});




}
/// @nodoc
class __$AttendanceModelResponseCopyWithImpl<$Res>
    implements _$AttendanceModelResponseCopyWith<$Res> {
  __$AttendanceModelResponseCopyWithImpl(this._self, this._then);

  final _AttendanceModelResponse _self;
  final $Res Function(_AttendanceModelResponse) _then;

/// Create a copy of AttendanceModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? percentage = freezed,Object? records = null,}) {
  return _then(_AttendanceModelResponse(
percentage: freezed == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as String?,records: null == records ? _self._records : records // ignore: cast_nullable_to_non_nullable
as List<AttendanceRecordModel>,
  ));
}


}


/// @nodoc
mixin _$AttendanceRecordModel implements DiagnosticableTreeMixin {

@AsInt() int? get id;@AsString() String? get date;@AsString() String? get attend;@AsString() String? get leave;@AsString() String? get delay;@AsString() String? get points;@AsString() String? get userName;@JsonKey(name: 'time_in_SSt')@AsString() String? get timeAtWork;@AsString() String? get askedNote;@AsString() String? get reportProblems;@AsString() String? get totalOvertimeHours;
/// Create a copy of AttendanceRecordModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceRecordModelCopyWith<AttendanceRecordModel> get copyWith => _$AttendanceRecordModelCopyWithImpl<AttendanceRecordModel>(this as AttendanceRecordModel, _$identity);

  /// Serializes this AttendanceRecordModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as AttendanceRecordModel;
  properties
    ..add(DiagnosticsProperty('type', 'AttendanceRecordModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('date', _this.date))..add(DiagnosticsProperty('attend', _this.attend))..add(DiagnosticsProperty('leave', _this.leave))..add(DiagnosticsProperty('delay', _this.delay))..add(DiagnosticsProperty('points', _this.points))..add(DiagnosticsProperty('userName', _this.userName))..add(DiagnosticsProperty('timeAtWork', _this.timeAtWork))..add(DiagnosticsProperty('askedNote', _this.askedNote))..add(DiagnosticsProperty('reportProblems', _this.reportProblems))..add(DiagnosticsProperty('totalOvertimeHours', _this.totalOvertimeHours));
}

@override
bool operator ==(Object other) {
  final _this = this as AttendanceRecordModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceRecordModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.attend, _this.attend) || other.attend == _this.attend)&&(identical(other.leave, _this.leave) || other.leave == _this.leave)&&(identical(other.delay, _this.delay) || other.delay == _this.delay)&&(identical(other.points, _this.points) || other.points == _this.points)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.timeAtWork, _this.timeAtWork) || other.timeAtWork == _this.timeAtWork)&&(identical(other.askedNote, _this.askedNote) || other.askedNote == _this.askedNote)&&(identical(other.reportProblems, _this.reportProblems) || other.reportProblems == _this.reportProblems)&&(identical(other.totalOvertimeHours, _this.totalOvertimeHours) || other.totalOvertimeHours == _this.totalOvertimeHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceRecordModel;
  return Object.hash(runtimeType,_this.id,_this.date,_this.attend,_this.leave,_this.delay,_this.points,_this.userName,_this.timeAtWork,_this.askedNote,_this.reportProblems,_this.totalOvertimeHours);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as AttendanceRecordModel;
  return 'AttendanceRecordModel(id: ${_this.id}, date: ${_this.date}, attend: ${_this.attend}, leave: ${_this.leave}, delay: ${_this.delay}, points: ${_this.points}, userName: ${_this.userName}, timeAtWork: ${_this.timeAtWork}, askedNote: ${_this.askedNote}, reportProblems: ${_this.reportProblems}, totalOvertimeHours: ${_this.totalOvertimeHours})';
}


}

/// @nodoc
abstract mixin class $AttendanceRecordModelCopyWith<$Res>  {
  factory $AttendanceRecordModelCopyWith(AttendanceRecordModel value, $Res Function(AttendanceRecordModel) _then) = _$AttendanceRecordModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id,@AsString() String? date,@AsString() String? attend,@AsString() String? leave,@AsString() String? delay,@AsString() String? points,@AsString() String? userName,@JsonKey(name: 'time_in_SSt')@AsString() String? timeAtWork,@AsString() String? askedNote,@AsString() String? reportProblems,@AsString() String? totalOvertimeHours
});




}
/// @nodoc
class _$AttendanceRecordModelCopyWithImpl<$Res>
    implements $AttendanceRecordModelCopyWith<$Res> {
  _$AttendanceRecordModelCopyWithImpl(this._self, this._then);

  final AttendanceRecordModel _self;
  final $Res Function(AttendanceRecordModel) _then;

/// Create a copy of AttendanceRecordModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? date = freezed,Object? attend = freezed,Object? leave = freezed,Object? delay = freezed,Object? points = freezed,Object? userName = freezed,Object? timeAtWork = freezed,Object? askedNote = freezed,Object? reportProblems = freezed,Object? totalOvertimeHours = freezed,}) {
  return _then(AttendanceRecordModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,attend: freezed == attend ? _self.attend : attend // ignore: cast_nullable_to_non_nullable
as String?,leave: freezed == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as String?,delay: freezed == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as String?,points: freezed == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as String?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,timeAtWork: freezed == timeAtWork ? _self.timeAtWork : timeAtWork // ignore: cast_nullable_to_non_nullable
as String?,askedNote: freezed == askedNote ? _self.askedNote : askedNote // ignore: cast_nullable_to_non_nullable
as String?,reportProblems: freezed == reportProblems ? _self.reportProblems : reportProblems // ignore: cast_nullable_to_non_nullable
as String?,totalOvertimeHours: freezed == totalOvertimeHours ? _self.totalOvertimeHours : totalOvertimeHours // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceRecordModel].
extension AttendanceRecordModelPatterns on AttendanceRecordModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceRecordModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceRecordModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceRecordModel value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceRecordModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceRecordModel value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceRecordModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? date, @AsString()  String? attend, @AsString()  String? leave, @AsString()  String? delay, @AsString()  String? points, @AsString()  String? userName, @JsonKey(name: 'time_in_SSt')@AsString()  String? timeAtWork, @AsString()  String? askedNote, @AsString()  String? reportProblems, @AsString()  String? totalOvertimeHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceRecordModel() when $default != null:
return $default(_that.id,_that.date,_that.attend,_that.leave,_that.delay,_that.points,_that.userName,_that.timeAtWork,_that.askedNote,_that.reportProblems,_that.totalOvertimeHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? date, @AsString()  String? attend, @AsString()  String? leave, @AsString()  String? delay, @AsString()  String? points, @AsString()  String? userName, @JsonKey(name: 'time_in_SSt')@AsString()  String? timeAtWork, @AsString()  String? askedNote, @AsString()  String? reportProblems, @AsString()  String? totalOvertimeHours)  $default,) {final _that = this;
switch (_that) {
case _AttendanceRecordModel():
return $default(_that.id,_that.date,_that.attend,_that.leave,_that.delay,_that.points,_that.userName,_that.timeAtWork,_that.askedNote,_that.reportProblems,_that.totalOvertimeHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id, @AsString()  String? date, @AsString()  String? attend, @AsString()  String? leave, @AsString()  String? delay, @AsString()  String? points, @AsString()  String? userName, @JsonKey(name: 'time_in_SSt')@AsString()  String? timeAtWork, @AsString()  String? askedNote, @AsString()  String? reportProblems, @AsString()  String? totalOvertimeHours)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceRecordModel() when $default != null:
return $default(_that.id,_that.date,_that.attend,_that.leave,_that.delay,_that.points,_that.userName,_that.timeAtWork,_that.askedNote,_that.reportProblems,_that.totalOvertimeHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceRecordModel with DiagnosticableTreeMixin implements AttendanceRecordModel {
  const _AttendanceRecordModel({@AsInt() this.id, @AsString() this.date, @AsString() this.attend, @AsString() this.leave, @AsString() this.delay, @AsString() this.points, @AsString() this.userName, @JsonKey(name: 'time_in_SSt')@AsString() this.timeAtWork, @AsString() this.askedNote, @AsString() this.reportProblems, @AsString() this.totalOvertimeHours});
  factory _AttendanceRecordModel.fromJson(Map<String, dynamic> json) => _$AttendanceRecordModelFromJson(json);

@override@AsInt() final  int? id;
@override@AsString() final  String? date;
@override@AsString() final  String? attend;
@override@AsString() final  String? leave;
@override@AsString() final  String? delay;
@override@AsString() final  String? points;
@override@AsString() final  String? userName;
@override@JsonKey(name: 'time_in_SSt')@AsString() final  String? timeAtWork;
@override@AsString() final  String? askedNote;
@override@AsString() final  String? reportProblems;
@override@AsString() final  String? totalOvertimeHours;

/// Create a copy of AttendanceRecordModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceRecordModelCopyWith<_AttendanceRecordModel> get copyWith => __$AttendanceRecordModelCopyWithImpl<_AttendanceRecordModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceRecordModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AttendanceRecordModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('date', date))..add(DiagnosticsProperty('attend', attend))..add(DiagnosticsProperty('leave', leave))..add(DiagnosticsProperty('delay', delay))..add(DiagnosticsProperty('points', points))..add(DiagnosticsProperty('userName', userName))..add(DiagnosticsProperty('timeAtWork', timeAtWork))..add(DiagnosticsProperty('askedNote', askedNote))..add(DiagnosticsProperty('reportProblems', reportProblems))..add(DiagnosticsProperty('totalOvertimeHours', totalOvertimeHours));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceRecordModel&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.attend, attend) || other.attend == attend)&&(identical(other.leave, leave) || other.leave == leave)&&(identical(other.delay, delay) || other.delay == delay)&&(identical(other.points, points) || other.points == points)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.timeAtWork, timeAtWork) || other.timeAtWork == timeAtWork)&&(identical(other.askedNote, askedNote) || other.askedNote == askedNote)&&(identical(other.reportProblems, reportProblems) || other.reportProblems == reportProblems)&&(identical(other.totalOvertimeHours, totalOvertimeHours) || other.totalOvertimeHours == totalOvertimeHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,attend,leave,delay,points,userName,timeAtWork,askedNote,reportProblems,totalOvertimeHours);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AttendanceRecordModel(id: $id, date: $date, attend: $attend, leave: $leave, delay: $delay, points: $points, userName: $userName, timeAtWork: $timeAtWork, askedNote: $askedNote, reportProblems: $reportProblems, totalOvertimeHours: $totalOvertimeHours)';
}


}

/// @nodoc
abstract mixin class _$AttendanceRecordModelCopyWith<$Res> implements $AttendanceRecordModelCopyWith<$Res> {
  factory _$AttendanceRecordModelCopyWith(_AttendanceRecordModel value, $Res Function(_AttendanceRecordModel) _then) = __$AttendanceRecordModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id,@AsString() String? date,@AsString() String? attend,@AsString() String? leave,@AsString() String? delay,@AsString() String? points,@AsString() String? userName,@JsonKey(name: 'time_in_SSt')@AsString() String? timeAtWork,@AsString() String? askedNote,@AsString() String? reportProblems,@AsString() String? totalOvertimeHours
});




}
/// @nodoc
class __$AttendanceRecordModelCopyWithImpl<$Res>
    implements _$AttendanceRecordModelCopyWith<$Res> {
  __$AttendanceRecordModelCopyWithImpl(this._self, this._then);

  final _AttendanceRecordModel _self;
  final $Res Function(_AttendanceRecordModel) _then;

/// Create a copy of AttendanceRecordModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? date = freezed,Object? attend = freezed,Object? leave = freezed,Object? delay = freezed,Object? points = freezed,Object? userName = freezed,Object? timeAtWork = freezed,Object? askedNote = freezed,Object? reportProblems = freezed,Object? totalOvertimeHours = freezed,}) {
  return _then(_AttendanceRecordModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,attend: freezed == attend ? _self.attend : attend // ignore: cast_nullable_to_non_nullable
as String?,leave: freezed == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as String?,delay: freezed == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as String?,points: freezed == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as String?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,timeAtWork: freezed == timeAtWork ? _self.timeAtWork : timeAtWork // ignore: cast_nullable_to_non_nullable
as String?,askedNote: freezed == askedNote ? _self.askedNote : askedNote // ignore: cast_nullable_to_non_nullable
as String?,reportProblems: freezed == reportProblems ? _self.reportProblems : reportProblems // ignore: cast_nullable_to_non_nullable
as String?,totalOvertimeHours: freezed == totalOvertimeHours ? _self.totalOvertimeHours : totalOvertimeHours // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
