// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complaint_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ComplaintModel implements DiagnosticableTreeMixin {

@AsInt() int? get id;@AsString() String? get userName;@AsString() String? get section;@AsString() String? get role;@AsString() String? get type;@AsString() String? get userNote;@AsString() String? get adminNote;@AsString() String? get managerNote;@AsString() String? get status;/// When the manager will meet the employee, for "Meet Manger" requests.
@AsString() String? get managerTime;@AsString() String? get createdAt;
/// Create a copy of ComplaintModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintModelCopyWith<ComplaintModel> get copyWith => _$ComplaintModelCopyWithImpl<ComplaintModel>(this as ComplaintModel, _$identity);

  /// Serializes this ComplaintModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ComplaintModel;
  properties
    ..add(DiagnosticsProperty('type', 'ComplaintModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('userName', _this.userName))..add(DiagnosticsProperty('section', _this.section))..add(DiagnosticsProperty('role', _this.role))..add(DiagnosticsProperty('type', _this.type))..add(DiagnosticsProperty('userNote', _this.userNote))..add(DiagnosticsProperty('adminNote', _this.adminNote))..add(DiagnosticsProperty('managerNote', _this.managerNote))..add(DiagnosticsProperty('status', _this.status))..add(DiagnosticsProperty('managerTime', _this.managerTime))..add(DiagnosticsProperty('createdAt', _this.createdAt));
}

@override
bool operator ==(Object other) {
  final _this = this as ComplaintModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.userNote, _this.userNote) || other.userNote == _this.userNote)&&(identical(other.adminNote, _this.adminNote) || other.adminNote == _this.adminNote)&&(identical(other.managerNote, _this.managerNote) || other.managerNote == _this.managerNote)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.managerTime, _this.managerTime) || other.managerTime == _this.managerTime)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComplaintModel;
  return Object.hash(runtimeType,_this.id,_this.userName,_this.section,_this.role,_this.type,_this.userNote,_this.adminNote,_this.managerNote,_this.status,_this.managerTime,_this.createdAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ComplaintModel;
  return 'ComplaintModel(id: ${_this.id}, userName: ${_this.userName}, section: ${_this.section}, role: ${_this.role}, type: ${_this.type}, userNote: ${_this.userNote}, adminNote: ${_this.adminNote}, managerNote: ${_this.managerNote}, status: ${_this.status}, managerTime: ${_this.managerTime}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ComplaintModelCopyWith<$Res>  {
  factory $ComplaintModelCopyWith(ComplaintModel value, $Res Function(ComplaintModel) _then) = _$ComplaintModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id,@AsString() String? userName,@AsString() String? section,@AsString() String? role,@AsString() String? type,@AsString() String? userNote,@AsString() String? adminNote,@AsString() String? managerNote,@AsString() String? status,@AsString() String? managerTime,@AsString() String? createdAt
});




}
/// @nodoc
class _$ComplaintModelCopyWithImpl<$Res>
    implements $ComplaintModelCopyWith<$Res> {
  _$ComplaintModelCopyWithImpl(this._self, this._then);

  final ComplaintModel _self;
  final $Res Function(ComplaintModel) _then;

/// Create a copy of ComplaintModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? userName = freezed,Object? section = freezed,Object? role = freezed,Object? type = freezed,Object? userNote = freezed,Object? adminNote = freezed,Object? managerNote = freezed,Object? status = freezed,Object? managerTime = freezed,Object? createdAt = freezed,}) {
  return _then(ComplaintModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,userNote: freezed == userNote ? _self.userNote : userNote // ignore: cast_nullable_to_non_nullable
as String?,adminNote: freezed == adminNote ? _self.adminNote : adminNote // ignore: cast_nullable_to_non_nullable
as String?,managerNote: freezed == managerNote ? _self.managerNote : managerNote // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,managerTime: freezed == managerTime ? _self.managerTime : managerTime // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ComplaintModel].
extension ComplaintModelPatterns on ComplaintModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComplaintModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComplaintModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComplaintModel value)  $default,){
final _that = this;
switch (_that) {
case _ComplaintModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComplaintModel value)?  $default,){
final _that = this;
switch (_that) {
case _ComplaintModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? userName, @AsString()  String? section, @AsString()  String? role, @AsString()  String? type, @AsString()  String? userNote, @AsString()  String? adminNote, @AsString()  String? managerNote, @AsString()  String? status, @AsString()  String? managerTime, @AsString()  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComplaintModel() when $default != null:
return $default(_that.id,_that.userName,_that.section,_that.role,_that.type,_that.userNote,_that.adminNote,_that.managerNote,_that.status,_that.managerTime,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? userName, @AsString()  String? section, @AsString()  String? role, @AsString()  String? type, @AsString()  String? userNote, @AsString()  String? adminNote, @AsString()  String? managerNote, @AsString()  String? status, @AsString()  String? managerTime, @AsString()  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ComplaintModel():
return $default(_that.id,_that.userName,_that.section,_that.role,_that.type,_that.userNote,_that.adminNote,_that.managerNote,_that.status,_that.managerTime,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id, @AsString()  String? userName, @AsString()  String? section, @AsString()  String? role, @AsString()  String? type, @AsString()  String? userNote, @AsString()  String? adminNote, @AsString()  String? managerNote, @AsString()  String? status, @AsString()  String? managerTime, @AsString()  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ComplaintModel() when $default != null:
return $default(_that.id,_that.userName,_that.section,_that.role,_that.type,_that.userNote,_that.adminNote,_that.managerNote,_that.status,_that.managerTime,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ComplaintModel extends ComplaintModel with DiagnosticableTreeMixin {
  const _ComplaintModel({@AsInt() this.id, @AsString() this.userName, @AsString() this.section, @AsString() this.role, @AsString() this.type, @AsString() this.userNote, @AsString() this.adminNote, @AsString() this.managerNote, @AsString() this.status, @AsString() this.managerTime, @AsString() this.createdAt}): super._();
  factory _ComplaintModel.fromJson(Map<String, dynamic> json) => _$ComplaintModelFromJson(json);

@override@AsInt() final  int? id;
@override@AsString() final  String? userName;
@override@AsString() final  String? section;
@override@AsString() final  String? role;
@override@AsString() final  String? type;
@override@AsString() final  String? userNote;
@override@AsString() final  String? adminNote;
@override@AsString() final  String? managerNote;
@override@AsString() final  String? status;
/// When the manager will meet the employee, for "Meet Manger" requests.
@override@AsString() final  String? managerTime;
@override@AsString() final  String? createdAt;

/// Create a copy of ComplaintModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintModelCopyWith<_ComplaintModel> get copyWith => __$ComplaintModelCopyWithImpl<_ComplaintModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComplaintModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ComplaintModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('userName', userName))..add(DiagnosticsProperty('section', section))..add(DiagnosticsProperty('role', role))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('userNote', userNote))..add(DiagnosticsProperty('adminNote', adminNote))..add(DiagnosticsProperty('managerNote', managerNote))..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('managerTime', managerTime))..add(DiagnosticsProperty('createdAt', createdAt));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComplaintModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.section, section) || other.section == section)&&(identical(other.role, role) || other.role == role)&&(identical(other.type, type) || other.type == type)&&(identical(other.userNote, userNote) || other.userNote == userNote)&&(identical(other.adminNote, adminNote) || other.adminNote == adminNote)&&(identical(other.managerNote, managerNote) || other.managerNote == managerNote)&&(identical(other.status, status) || other.status == status)&&(identical(other.managerTime, managerTime) || other.managerTime == managerTime)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userName,section,role,type,userNote,adminNote,managerNote,status,managerTime,createdAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ComplaintModel(id: $id, userName: $userName, section: $section, role: $role, type: $type, userNote: $userNote, adminNote: $adminNote, managerNote: $managerNote, status: $status, managerTime: $managerTime, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ComplaintModelCopyWith<$Res> implements $ComplaintModelCopyWith<$Res> {
  factory _$ComplaintModelCopyWith(_ComplaintModel value, $Res Function(_ComplaintModel) _then) = __$ComplaintModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id,@AsString() String? userName,@AsString() String? section,@AsString() String? role,@AsString() String? type,@AsString() String? userNote,@AsString() String? adminNote,@AsString() String? managerNote,@AsString() String? status,@AsString() String? managerTime,@AsString() String? createdAt
});




}
/// @nodoc
class __$ComplaintModelCopyWithImpl<$Res>
    implements _$ComplaintModelCopyWith<$Res> {
  __$ComplaintModelCopyWithImpl(this._self, this._then);

  final _ComplaintModel _self;
  final $Res Function(_ComplaintModel) _then;

/// Create a copy of ComplaintModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? userName = freezed,Object? section = freezed,Object? role = freezed,Object? type = freezed,Object? userNote = freezed,Object? adminNote = freezed,Object? managerNote = freezed,Object? status = freezed,Object? managerTime = freezed,Object? createdAt = freezed,}) {
  return _then(_ComplaintModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,userNote: freezed == userNote ? _self.userNote : userNote // ignore: cast_nullable_to_non_nullable
as String?,adminNote: freezed == adminNote ? _self.adminNote : adminNote // ignore: cast_nullable_to_non_nullable
as String?,managerNote: freezed == managerNote ? _self.managerNote : managerNote // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,managerTime: freezed == managerTime ? _self.managerTime : managerTime // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
