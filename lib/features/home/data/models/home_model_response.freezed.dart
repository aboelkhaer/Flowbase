// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeModelResponse implements DiagnosticableTreeMixin {

 HomeDataModel? get data;
/// Create a copy of HomeModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeModelResponseCopyWith<HomeModelResponse> get copyWith => _$HomeModelResponseCopyWithImpl<HomeModelResponse>(this as HomeModelResponse, _$identity);

  /// Serializes this HomeModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'HomeModelResponse'))
    ..add(DiagnosticsProperty('data', _this.data));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeModelResponse&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeModelResponse;
  return Object.hash(runtimeType,_this.data);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeModelResponse;
  return 'HomeModelResponse(data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $HomeModelResponseCopyWith<$Res>  {
  factory $HomeModelResponseCopyWith(HomeModelResponse value, $Res Function(HomeModelResponse) _then) = _$HomeModelResponseCopyWithImpl;
@useResult
$Res call({
 HomeDataModel? data
});


$HomeDataModelCopyWith<$Res>? get data;

}
/// @nodoc
class _$HomeModelResponseCopyWithImpl<$Res>
    implements $HomeModelResponseCopyWith<$Res> {
  _$HomeModelResponseCopyWithImpl(this._self, this._then);

  final HomeModelResponse _self;
  final $Res Function(HomeModelResponse) _then;

/// Create a copy of HomeModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,}) {
  return _then(HomeModelResponse(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HomeDataModel?,
  ));
}
/// Create a copy of HomeModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeDataModelCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $HomeDataModelCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeModelResponse].
extension HomeModelResponsePatterns on HomeModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _HomeModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _HomeModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HomeDataModel? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeModelResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HomeDataModel? data)  $default,) {final _that = this;
switch (_that) {
case _HomeModelResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HomeDataModel? data)?  $default,) {final _that = this;
switch (_that) {
case _HomeModelResponse() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeModelResponse with DiagnosticableTreeMixin implements HomeModelResponse {
  const _HomeModelResponse({this.data});
  factory _HomeModelResponse.fromJson(Map<String, dynamic> json) => _$HomeModelResponseFromJson(json);

@override final  HomeDataModel? data;

/// Create a copy of HomeModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeModelResponseCopyWith<_HomeModelResponse> get copyWith => __$HomeModelResponseCopyWithImpl<_HomeModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeModelResponse'))
    ..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeModelResponse&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,data);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeModelResponse(data: $data)';
}


}

/// @nodoc
abstract mixin class _$HomeModelResponseCopyWith<$Res> implements $HomeModelResponseCopyWith<$Res> {
  factory _$HomeModelResponseCopyWith(_HomeModelResponse value, $Res Function(_HomeModelResponse) _then) = __$HomeModelResponseCopyWithImpl;
@override @useResult
$Res call({
 HomeDataModel? data
});


@override $HomeDataModelCopyWith<$Res>? get data;

}
/// @nodoc
class __$HomeModelResponseCopyWithImpl<$Res>
    implements _$HomeModelResponseCopyWith<$Res> {
  __$HomeModelResponseCopyWithImpl(this._self, this._then);

  final _HomeModelResponse _self;
  final $Res Function(_HomeModelResponse) _then;

/// Create a copy of HomeModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(_HomeModelResponse(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HomeDataModel?,
  ));
}

/// Create a copy of HomeModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeDataModelCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $HomeDataModelCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$HomeDataModel implements DiagnosticableTreeMixin {

 HomePersonalModel? get personal;/// Present when the employee manages people; null for agents.
 Map<String, dynamic>? get management;/// Optional; preferred source is login/bootstrap/permissions.
@JsonKey(fromJson: optionalStringListFromJson) List<String>? get features;
/// Create a copy of HomeDataModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeDataModelCopyWith<HomeDataModel> get copyWith => _$HomeDataModelCopyWithImpl<HomeDataModel>(this as HomeDataModel, _$identity);

  /// Serializes this HomeDataModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeDataModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomeDataModel'))
    ..add(DiagnosticsProperty('personal', _this.personal))..add(DiagnosticsProperty('management', _this.management))..add(DiagnosticsProperty('features', _this.features));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeDataModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeDataModel&&(identical(other.personal, _this.personal) || other.personal == _this.personal)&&const DeepCollectionEquality().equals(other.management, _this.management)&&const DeepCollectionEquality().equals(other.features, _this.features));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeDataModel;
  return Object.hash(runtimeType,_this.personal,const DeepCollectionEquality().hash(_this.management),const DeepCollectionEquality().hash(_this.features));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeDataModel;
  return 'HomeDataModel(personal: ${_this.personal}, management: ${_this.management}, features: ${_this.features})';
}


}

/// @nodoc
abstract mixin class $HomeDataModelCopyWith<$Res>  {
  factory $HomeDataModelCopyWith(HomeDataModel value, $Res Function(HomeDataModel) _then) = _$HomeDataModelCopyWithImpl;
@useResult
$Res call({
 HomePersonalModel? personal, Map<String, dynamic>? management,@JsonKey(fromJson: optionalStringListFromJson) List<String>? features
});


$HomePersonalModelCopyWith<$Res>? get personal;

}
/// @nodoc
class _$HomeDataModelCopyWithImpl<$Res>
    implements $HomeDataModelCopyWith<$Res> {
  _$HomeDataModelCopyWithImpl(this._self, this._then);

  final HomeDataModel _self;
  final $Res Function(HomeDataModel) _then;

/// Create a copy of HomeDataModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? personal = freezed,Object? management = freezed,Object? features = freezed,}) {
  return _then(HomeDataModel(
personal: freezed == personal ? _self.personal : personal // ignore: cast_nullable_to_non_nullable
as HomePersonalModel?,management: freezed == management ? _self.management : management // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,features: freezed == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of HomeDataModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomePersonalModelCopyWith<$Res>? get personal {
    if (_self.personal == null) {
    return null;
  }

  return $HomePersonalModelCopyWith<$Res>(_self.personal!, (value) {
    return _then(_self.copyWith(personal: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeDataModel].
extension HomeDataModelPatterns on HomeDataModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeDataModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeDataModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeDataModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeDataModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeDataModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeDataModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HomePersonalModel? personal,  Map<String, dynamic>? management, @JsonKey(fromJson: optionalStringListFromJson)  List<String>? features)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeDataModel() when $default != null:
return $default(_that.personal,_that.management,_that.features);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HomePersonalModel? personal,  Map<String, dynamic>? management, @JsonKey(fromJson: optionalStringListFromJson)  List<String>? features)  $default,) {final _that = this;
switch (_that) {
case _HomeDataModel():
return $default(_that.personal,_that.management,_that.features);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HomePersonalModel? personal,  Map<String, dynamic>? management, @JsonKey(fromJson: optionalStringListFromJson)  List<String>? features)?  $default,) {final _that = this;
switch (_that) {
case _HomeDataModel() when $default != null:
return $default(_that.personal,_that.management,_that.features);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeDataModel extends HomeDataModel with DiagnosticableTreeMixin {
  const _HomeDataModel({this.personal,  Map<String, dynamic>? management, @JsonKey(fromJson: optionalStringListFromJson)  List<String>? features}): _management = management,_features = features,super._();
  factory _HomeDataModel.fromJson(Map<String, dynamic> json) => _$HomeDataModelFromJson(json);

@override final  HomePersonalModel? personal;
/// Present when the employee manages people; null for agents.
 final  Map<String, dynamic>? _management;
/// Present when the employee manages people; null for agents.
@override Map<String, dynamic>? get management {
  final value = _management;
  if (value == null) return null;
  if (_management is EqualUnmodifiableMapView) return _management;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Optional; preferred source is login/bootstrap/permissions.
 final  List<String>? _features;
/// Optional; preferred source is login/bootstrap/permissions.
@override@JsonKey(fromJson: optionalStringListFromJson) List<String>? get features {
  final value = _features;
  if (value == null) return null;
  if (_features is EqualUnmodifiableListView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of HomeDataModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeDataModelCopyWith<_HomeDataModel> get copyWith => __$HomeDataModelCopyWithImpl<_HomeDataModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeDataModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeDataModel'))
    ..add(DiagnosticsProperty('personal', personal))..add(DiagnosticsProperty('management', management))..add(DiagnosticsProperty('features', features));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeDataModel&&(identical(other.personal, personal) || other.personal == personal)&&const DeepCollectionEquality().equals(other.management, _management)&&const DeepCollectionEquality().equals(other.features, _features));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,personal,const DeepCollectionEquality().hash(_management),const DeepCollectionEquality().hash(_features));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeDataModel(personal: $personal, management: $management, features: $features)';
}


}

/// @nodoc
abstract mixin class _$HomeDataModelCopyWith<$Res> implements $HomeDataModelCopyWith<$Res> {
  factory _$HomeDataModelCopyWith(_HomeDataModel value, $Res Function(_HomeDataModel) _then) = __$HomeDataModelCopyWithImpl;
@override @useResult
$Res call({
 HomePersonalModel? personal, Map<String, dynamic>? management,@JsonKey(fromJson: optionalStringListFromJson) List<String>? features
});


@override $HomePersonalModelCopyWith<$Res>? get personal;

}
/// @nodoc
class __$HomeDataModelCopyWithImpl<$Res>
    implements _$HomeDataModelCopyWith<$Res> {
  __$HomeDataModelCopyWithImpl(this._self, this._then);

  final _HomeDataModel _self;
  final $Res Function(_HomeDataModel) _then;

/// Create a copy of HomeDataModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? personal = freezed,Object? management = freezed,Object? features = freezed,}) {
  return _then(_HomeDataModel(
personal: freezed == personal ? _self.personal : personal // ignore: cast_nullable_to_non_nullable
as HomePersonalModel?,management: freezed == management ? _self._management : management // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,features: freezed == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of HomeDataModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomePersonalModelCopyWith<$Res>? get personal {
    if (_self.personal == null) {
    return null;
  }

  return $HomePersonalModelCopyWith<$Res>(_self.personal!, (value) {
    return _then(_self.copyWith(personal: value));
  });
}
}


/// @nodoc
mixin _$HomePersonalModel implements DiagnosticableTreeMixin {

 HomeUserBriefModel? get user; HomeAttendanceSnapshotModel? get attendance; HomeLeaveSnapshotModel? get leave; HomePayrollSnapshotModel? get payroll; HomeSalesTargetsSnapshotModel? get salesTargets; HomeNotificationsSnapshotModel? get notifications;
/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomePersonalModelCopyWith<HomePersonalModel> get copyWith => _$HomePersonalModelCopyWithImpl<HomePersonalModel>(this as HomePersonalModel, _$identity);

  /// Serializes this HomePersonalModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomePersonalModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomePersonalModel'))
    ..add(DiagnosticsProperty('user', _this.user))..add(DiagnosticsProperty('attendance', _this.attendance))..add(DiagnosticsProperty('leave', _this.leave))..add(DiagnosticsProperty('payroll', _this.payroll))..add(DiagnosticsProperty('salesTargets', _this.salesTargets))..add(DiagnosticsProperty('notifications', _this.notifications));
}

@override
bool operator ==(Object other) {
  final _this = this as HomePersonalModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomePersonalModel&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.attendance, _this.attendance) || other.attendance == _this.attendance)&&(identical(other.leave, _this.leave) || other.leave == _this.leave)&&(identical(other.payroll, _this.payroll) || other.payroll == _this.payroll)&&(identical(other.salesTargets, _this.salesTargets) || other.salesTargets == _this.salesTargets)&&(identical(other.notifications, _this.notifications) || other.notifications == _this.notifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomePersonalModel;
  return Object.hash(runtimeType,_this.user,_this.attendance,_this.leave,_this.payroll,_this.salesTargets,_this.notifications);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomePersonalModel;
  return 'HomePersonalModel(user: ${_this.user}, attendance: ${_this.attendance}, leave: ${_this.leave}, payroll: ${_this.payroll}, salesTargets: ${_this.salesTargets}, notifications: ${_this.notifications})';
}


}

/// @nodoc
abstract mixin class $HomePersonalModelCopyWith<$Res>  {
  factory $HomePersonalModelCopyWith(HomePersonalModel value, $Res Function(HomePersonalModel) _then) = _$HomePersonalModelCopyWithImpl;
@useResult
$Res call({
 HomeUserBriefModel? user, HomeAttendanceSnapshotModel? attendance, HomeLeaveSnapshotModel? leave, HomePayrollSnapshotModel? payroll, HomeSalesTargetsSnapshotModel? salesTargets, HomeNotificationsSnapshotModel? notifications
});


$HomeUserBriefModelCopyWith<$Res>? get user;$HomeAttendanceSnapshotModelCopyWith<$Res>? get attendance;$HomeLeaveSnapshotModelCopyWith<$Res>? get leave;$HomePayrollSnapshotModelCopyWith<$Res>? get payroll;$HomeSalesTargetsSnapshotModelCopyWith<$Res>? get salesTargets;$HomeNotificationsSnapshotModelCopyWith<$Res>? get notifications;

}
/// @nodoc
class _$HomePersonalModelCopyWithImpl<$Res>
    implements $HomePersonalModelCopyWith<$Res> {
  _$HomePersonalModelCopyWithImpl(this._self, this._then);

  final HomePersonalModel _self;
  final $Res Function(HomePersonalModel) _then;

/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = freezed,Object? attendance = freezed,Object? leave = freezed,Object? payroll = freezed,Object? salesTargets = freezed,Object? notifications = freezed,}) {
  return _then(HomePersonalModel(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as HomeUserBriefModel?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as HomeAttendanceSnapshotModel?,leave: freezed == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as HomeLeaveSnapshotModel?,payroll: freezed == payroll ? _self.payroll : payroll // ignore: cast_nullable_to_non_nullable
as HomePayrollSnapshotModel?,salesTargets: freezed == salesTargets ? _self.salesTargets : salesTargets // ignore: cast_nullable_to_non_nullable
as HomeSalesTargetsSnapshotModel?,notifications: freezed == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as HomeNotificationsSnapshotModel?,
  ));
}
/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeUserBriefModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $HomeUserBriefModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeAttendanceSnapshotModelCopyWith<$Res>? get attendance {
    if (_self.attendance == null) {
    return null;
  }

  return $HomeAttendanceSnapshotModelCopyWith<$Res>(_self.attendance!, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeLeaveSnapshotModelCopyWith<$Res>? get leave {
    if (_self.leave == null) {
    return null;
  }

  return $HomeLeaveSnapshotModelCopyWith<$Res>(_self.leave!, (value) {
    return _then(_self.copyWith(leave: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomePayrollSnapshotModelCopyWith<$Res>? get payroll {
    if (_self.payroll == null) {
    return null;
  }

  return $HomePayrollSnapshotModelCopyWith<$Res>(_self.payroll!, (value) {
    return _then(_self.copyWith(payroll: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeSalesTargetsSnapshotModelCopyWith<$Res>? get salesTargets {
    if (_self.salesTargets == null) {
    return null;
  }

  return $HomeSalesTargetsSnapshotModelCopyWith<$Res>(_self.salesTargets!, (value) {
    return _then(_self.copyWith(salesTargets: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeNotificationsSnapshotModelCopyWith<$Res>? get notifications {
    if (_self.notifications == null) {
    return null;
  }

  return $HomeNotificationsSnapshotModelCopyWith<$Res>(_self.notifications!, (value) {
    return _then(_self.copyWith(notifications: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomePersonalModel].
extension HomePersonalModelPatterns on HomePersonalModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomePersonalModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomePersonalModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomePersonalModel value)  $default,){
final _that = this;
switch (_that) {
case _HomePersonalModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomePersonalModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomePersonalModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HomeUserBriefModel? user,  HomeAttendanceSnapshotModel? attendance,  HomeLeaveSnapshotModel? leave,  HomePayrollSnapshotModel? payroll,  HomeSalesTargetsSnapshotModel? salesTargets,  HomeNotificationsSnapshotModel? notifications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomePersonalModel() when $default != null:
return $default(_that.user,_that.attendance,_that.leave,_that.payroll,_that.salesTargets,_that.notifications);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HomeUserBriefModel? user,  HomeAttendanceSnapshotModel? attendance,  HomeLeaveSnapshotModel? leave,  HomePayrollSnapshotModel? payroll,  HomeSalesTargetsSnapshotModel? salesTargets,  HomeNotificationsSnapshotModel? notifications)  $default,) {final _that = this;
switch (_that) {
case _HomePersonalModel():
return $default(_that.user,_that.attendance,_that.leave,_that.payroll,_that.salesTargets,_that.notifications);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HomeUserBriefModel? user,  HomeAttendanceSnapshotModel? attendance,  HomeLeaveSnapshotModel? leave,  HomePayrollSnapshotModel? payroll,  HomeSalesTargetsSnapshotModel? salesTargets,  HomeNotificationsSnapshotModel? notifications)?  $default,) {final _that = this;
switch (_that) {
case _HomePersonalModel() when $default != null:
return $default(_that.user,_that.attendance,_that.leave,_that.payroll,_that.salesTargets,_that.notifications);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomePersonalModel with DiagnosticableTreeMixin implements HomePersonalModel {
  const _HomePersonalModel({this.user, this.attendance, this.leave, this.payroll, this.salesTargets, this.notifications});
  factory _HomePersonalModel.fromJson(Map<String, dynamic> json) => _$HomePersonalModelFromJson(json);

@override final  HomeUserBriefModel? user;
@override final  HomeAttendanceSnapshotModel? attendance;
@override final  HomeLeaveSnapshotModel? leave;
@override final  HomePayrollSnapshotModel? payroll;
@override final  HomeSalesTargetsSnapshotModel? salesTargets;
@override final  HomeNotificationsSnapshotModel? notifications;

/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomePersonalModelCopyWith<_HomePersonalModel> get copyWith => __$HomePersonalModelCopyWithImpl<_HomePersonalModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomePersonalModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomePersonalModel'))
    ..add(DiagnosticsProperty('user', user))..add(DiagnosticsProperty('attendance', attendance))..add(DiagnosticsProperty('leave', leave))..add(DiagnosticsProperty('payroll', payroll))..add(DiagnosticsProperty('salesTargets', salesTargets))..add(DiagnosticsProperty('notifications', notifications));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomePersonalModel&&(identical(other.user, user) || other.user == user)&&(identical(other.attendance, attendance) || other.attendance == attendance)&&(identical(other.leave, leave) || other.leave == leave)&&(identical(other.payroll, payroll) || other.payroll == payroll)&&(identical(other.salesTargets, salesTargets) || other.salesTargets == salesTargets)&&(identical(other.notifications, notifications) || other.notifications == notifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,user,attendance,leave,payroll,salesTargets,notifications);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomePersonalModel(user: $user, attendance: $attendance, leave: $leave, payroll: $payroll, salesTargets: $salesTargets, notifications: $notifications)';
}


}

/// @nodoc
abstract mixin class _$HomePersonalModelCopyWith<$Res> implements $HomePersonalModelCopyWith<$Res> {
  factory _$HomePersonalModelCopyWith(_HomePersonalModel value, $Res Function(_HomePersonalModel) _then) = __$HomePersonalModelCopyWithImpl;
@override @useResult
$Res call({
 HomeUserBriefModel? user, HomeAttendanceSnapshotModel? attendance, HomeLeaveSnapshotModel? leave, HomePayrollSnapshotModel? payroll, HomeSalesTargetsSnapshotModel? salesTargets, HomeNotificationsSnapshotModel? notifications
});


@override $HomeUserBriefModelCopyWith<$Res>? get user;@override $HomeAttendanceSnapshotModelCopyWith<$Res>? get attendance;@override $HomeLeaveSnapshotModelCopyWith<$Res>? get leave;@override $HomePayrollSnapshotModelCopyWith<$Res>? get payroll;@override $HomeSalesTargetsSnapshotModelCopyWith<$Res>? get salesTargets;@override $HomeNotificationsSnapshotModelCopyWith<$Res>? get notifications;

}
/// @nodoc
class __$HomePersonalModelCopyWithImpl<$Res>
    implements _$HomePersonalModelCopyWith<$Res> {
  __$HomePersonalModelCopyWithImpl(this._self, this._then);

  final _HomePersonalModel _self;
  final $Res Function(_HomePersonalModel) _then;

/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = freezed,Object? attendance = freezed,Object? leave = freezed,Object? payroll = freezed,Object? salesTargets = freezed,Object? notifications = freezed,}) {
  return _then(_HomePersonalModel(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as HomeUserBriefModel?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as HomeAttendanceSnapshotModel?,leave: freezed == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as HomeLeaveSnapshotModel?,payroll: freezed == payroll ? _self.payroll : payroll // ignore: cast_nullable_to_non_nullable
as HomePayrollSnapshotModel?,salesTargets: freezed == salesTargets ? _self.salesTargets : salesTargets // ignore: cast_nullable_to_non_nullable
as HomeSalesTargetsSnapshotModel?,notifications: freezed == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as HomeNotificationsSnapshotModel?,
  ));
}

/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeUserBriefModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $HomeUserBriefModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeAttendanceSnapshotModelCopyWith<$Res>? get attendance {
    if (_self.attendance == null) {
    return null;
  }

  return $HomeAttendanceSnapshotModelCopyWith<$Res>(_self.attendance!, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeLeaveSnapshotModelCopyWith<$Res>? get leave {
    if (_self.leave == null) {
    return null;
  }

  return $HomeLeaveSnapshotModelCopyWith<$Res>(_self.leave!, (value) {
    return _then(_self.copyWith(leave: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomePayrollSnapshotModelCopyWith<$Res>? get payroll {
    if (_self.payroll == null) {
    return null;
  }

  return $HomePayrollSnapshotModelCopyWith<$Res>(_self.payroll!, (value) {
    return _then(_self.copyWith(payroll: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeSalesTargetsSnapshotModelCopyWith<$Res>? get salesTargets {
    if (_self.salesTargets == null) {
    return null;
  }

  return $HomeSalesTargetsSnapshotModelCopyWith<$Res>(_self.salesTargets!, (value) {
    return _then(_self.copyWith(salesTargets: value));
  });
}/// Create a copy of HomePersonalModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeNotificationsSnapshotModelCopyWith<$Res>? get notifications {
    if (_self.notifications == null) {
    return null;
  }

  return $HomeNotificationsSnapshotModelCopyWith<$Res>(_self.notifications!, (value) {
    return _then(_self.copyWith(notifications: value));
  });
}
}


/// @nodoc
mixin _$HomeUserBriefModel implements DiagnosticableTreeMixin {

@AsInt() int? get id;@AsString() String? get name;@AsString() String? get jobTitle; HomeNamedRefModel? get section;
/// Create a copy of HomeUserBriefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeUserBriefModelCopyWith<HomeUserBriefModel> get copyWith => _$HomeUserBriefModelCopyWithImpl<HomeUserBriefModel>(this as HomeUserBriefModel, _$identity);

  /// Serializes this HomeUserBriefModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeUserBriefModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomeUserBriefModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('name', _this.name))..add(DiagnosticsProperty('jobTitle', _this.jobTitle))..add(DiagnosticsProperty('section', _this.section));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeUserBriefModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeUserBriefModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.jobTitle, _this.jobTitle) || other.jobTitle == _this.jobTitle)&&(identical(other.section, _this.section) || other.section == _this.section));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeUserBriefModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.jobTitle,_this.section);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeUserBriefModel;
  return 'HomeUserBriefModel(id: ${_this.id}, name: ${_this.name}, jobTitle: ${_this.jobTitle}, section: ${_this.section})';
}


}

/// @nodoc
abstract mixin class $HomeUserBriefModelCopyWith<$Res>  {
  factory $HomeUserBriefModelCopyWith(HomeUserBriefModel value, $Res Function(HomeUserBriefModel) _then) = _$HomeUserBriefModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id,@AsString() String? name,@AsString() String? jobTitle, HomeNamedRefModel? section
});


$HomeNamedRefModelCopyWith<$Res>? get section;

}
/// @nodoc
class _$HomeUserBriefModelCopyWithImpl<$Res>
    implements $HomeUserBriefModelCopyWith<$Res> {
  _$HomeUserBriefModelCopyWithImpl(this._self, this._then);

  final HomeUserBriefModel _self;
  final $Res Function(HomeUserBriefModel) _then;

/// Create a copy of HomeUserBriefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? jobTitle = freezed,Object? section = freezed,}) {
  return _then(HomeUserBriefModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,jobTitle: freezed == jobTitle ? _self.jobTitle : jobTitle // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as HomeNamedRefModel?,
  ));
}
/// Create a copy of HomeUserBriefModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeNamedRefModelCopyWith<$Res>? get section {
    if (_self.section == null) {
    return null;
  }

  return $HomeNamedRefModelCopyWith<$Res>(_self.section!, (value) {
    return _then(_self.copyWith(section: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeUserBriefModel].
extension HomeUserBriefModelPatterns on HomeUserBriefModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeUserBriefModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeUserBriefModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeUserBriefModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeUserBriefModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeUserBriefModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeUserBriefModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? name, @AsString()  String? jobTitle,  HomeNamedRefModel? section)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeUserBriefModel() when $default != null:
return $default(_that.id,_that.name,_that.jobTitle,_that.section);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? name, @AsString()  String? jobTitle,  HomeNamedRefModel? section)  $default,) {final _that = this;
switch (_that) {
case _HomeUserBriefModel():
return $default(_that.id,_that.name,_that.jobTitle,_that.section);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id, @AsString()  String? name, @AsString()  String? jobTitle,  HomeNamedRefModel? section)?  $default,) {final _that = this;
switch (_that) {
case _HomeUserBriefModel() when $default != null:
return $default(_that.id,_that.name,_that.jobTitle,_that.section);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeUserBriefModel with DiagnosticableTreeMixin implements HomeUserBriefModel {
  const _HomeUserBriefModel({@AsInt() this.id, @AsString() this.name, @AsString() this.jobTitle, this.section});
  factory _HomeUserBriefModel.fromJson(Map<String, dynamic> json) => _$HomeUserBriefModelFromJson(json);

@override@AsInt() final  int? id;
@override@AsString() final  String? name;
@override@AsString() final  String? jobTitle;
@override final  HomeNamedRefModel? section;

/// Create a copy of HomeUserBriefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeUserBriefModelCopyWith<_HomeUserBriefModel> get copyWith => __$HomeUserBriefModelCopyWithImpl<_HomeUserBriefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeUserBriefModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeUserBriefModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('jobTitle', jobTitle))..add(DiagnosticsProperty('section', section));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeUserBriefModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.jobTitle, jobTitle) || other.jobTitle == jobTitle)&&(identical(other.section, section) || other.section == section));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,jobTitle,section);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeUserBriefModel(id: $id, name: $name, jobTitle: $jobTitle, section: $section)';
}


}

/// @nodoc
abstract mixin class _$HomeUserBriefModelCopyWith<$Res> implements $HomeUserBriefModelCopyWith<$Res> {
  factory _$HomeUserBriefModelCopyWith(_HomeUserBriefModel value, $Res Function(_HomeUserBriefModel) _then) = __$HomeUserBriefModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id,@AsString() String? name,@AsString() String? jobTitle, HomeNamedRefModel? section
});


@override $HomeNamedRefModelCopyWith<$Res>? get section;

}
/// @nodoc
class __$HomeUserBriefModelCopyWithImpl<$Res>
    implements _$HomeUserBriefModelCopyWith<$Res> {
  __$HomeUserBriefModelCopyWithImpl(this._self, this._then);

  final _HomeUserBriefModel _self;
  final $Res Function(_HomeUserBriefModel) _then;

/// Create a copy of HomeUserBriefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? jobTitle = freezed,Object? section = freezed,}) {
  return _then(_HomeUserBriefModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,jobTitle: freezed == jobTitle ? _self.jobTitle : jobTitle // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as HomeNamedRefModel?,
  ));
}

/// Create a copy of HomeUserBriefModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeNamedRefModelCopyWith<$Res>? get section {
    if (_self.section == null) {
    return null;
  }

  return $HomeNamedRefModelCopyWith<$Res>(_self.section!, (value) {
    return _then(_self.copyWith(section: value));
  });
}
}


/// @nodoc
mixin _$HomeNamedRefModel implements DiagnosticableTreeMixin {

@AsInt() int? get id;@AsString() String? get name;
/// Create a copy of HomeNamedRefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeNamedRefModelCopyWith<HomeNamedRefModel> get copyWith => _$HomeNamedRefModelCopyWithImpl<HomeNamedRefModel>(this as HomeNamedRefModel, _$identity);

  /// Serializes this HomeNamedRefModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeNamedRefModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomeNamedRefModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('name', _this.name));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeNamedRefModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeNamedRefModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeNamedRefModel;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeNamedRefModel;
  return 'HomeNamedRefModel(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $HomeNamedRefModelCopyWith<$Res>  {
  factory $HomeNamedRefModelCopyWith(HomeNamedRefModel value, $Res Function(HomeNamedRefModel) _then) = _$HomeNamedRefModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id,@AsString() String? name
});




}
/// @nodoc
class _$HomeNamedRefModelCopyWithImpl<$Res>
    implements $HomeNamedRefModelCopyWith<$Res> {
  _$HomeNamedRefModelCopyWithImpl(this._self, this._then);

  final HomeNamedRefModel _self;
  final $Res Function(HomeNamedRefModel) _then;

/// Create a copy of HomeNamedRefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(HomeNamedRefModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeNamedRefModel].
extension HomeNamedRefModelPatterns on HomeNamedRefModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeNamedRefModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeNamedRefModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeNamedRefModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeNamedRefModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeNamedRefModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeNamedRefModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeNamedRefModel() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? name)  $default,) {final _that = this;
switch (_that) {
case _HomeNamedRefModel():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id, @AsString()  String? name)?  $default,) {final _that = this;
switch (_that) {
case _HomeNamedRefModel() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeNamedRefModel with DiagnosticableTreeMixin implements HomeNamedRefModel {
  const _HomeNamedRefModel({@AsInt() this.id, @AsString() this.name});
  factory _HomeNamedRefModel.fromJson(Map<String, dynamic> json) => _$HomeNamedRefModelFromJson(json);

@override@AsInt() final  int? id;
@override@AsString() final  String? name;

/// Create a copy of HomeNamedRefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeNamedRefModelCopyWith<_HomeNamedRefModel> get copyWith => __$HomeNamedRefModelCopyWithImpl<_HomeNamedRefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeNamedRefModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeNamedRefModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeNamedRefModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeNamedRefModel(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$HomeNamedRefModelCopyWith<$Res> implements $HomeNamedRefModelCopyWith<$Res> {
  factory _$HomeNamedRefModelCopyWith(_HomeNamedRefModel value, $Res Function(_HomeNamedRefModel) _then) = __$HomeNamedRefModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id,@AsString() String? name
});




}
/// @nodoc
class __$HomeNamedRefModelCopyWithImpl<$Res>
    implements _$HomeNamedRefModelCopyWith<$Res> {
  __$HomeNamedRefModelCopyWithImpl(this._self, this._then);

  final _HomeNamedRefModel _self;
  final $Res Function(_HomeNamedRefModel) _then;

/// Create a copy of HomeNamedRefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_HomeNamedRefModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$HomeAttendanceSnapshotModel implements DiagnosticableTreeMixin {

@AsString() String? get workDate;@AsString() String? get status; HomeShiftModel? get shift;@AsString() String? get checkedInAt;@AsString() String? get checkedOutAt;@AsInt() int? get lateMinutes;@AsInt() int? get earlyMinutes;
/// Create a copy of HomeAttendanceSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeAttendanceSnapshotModelCopyWith<HomeAttendanceSnapshotModel> get copyWith => _$HomeAttendanceSnapshotModelCopyWithImpl<HomeAttendanceSnapshotModel>(this as HomeAttendanceSnapshotModel, _$identity);

  /// Serializes this HomeAttendanceSnapshotModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeAttendanceSnapshotModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomeAttendanceSnapshotModel'))
    ..add(DiagnosticsProperty('workDate', _this.workDate))..add(DiagnosticsProperty('status', _this.status))..add(DiagnosticsProperty('shift', _this.shift))..add(DiagnosticsProperty('checkedInAt', _this.checkedInAt))..add(DiagnosticsProperty('checkedOutAt', _this.checkedOutAt))..add(DiagnosticsProperty('lateMinutes', _this.lateMinutes))..add(DiagnosticsProperty('earlyMinutes', _this.earlyMinutes));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeAttendanceSnapshotModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeAttendanceSnapshotModel&&(identical(other.workDate, _this.workDate) || other.workDate == _this.workDate)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.shift, _this.shift) || other.shift == _this.shift)&&(identical(other.checkedInAt, _this.checkedInAt) || other.checkedInAt == _this.checkedInAt)&&(identical(other.checkedOutAt, _this.checkedOutAt) || other.checkedOutAt == _this.checkedOutAt)&&(identical(other.lateMinutes, _this.lateMinutes) || other.lateMinutes == _this.lateMinutes)&&(identical(other.earlyMinutes, _this.earlyMinutes) || other.earlyMinutes == _this.earlyMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeAttendanceSnapshotModel;
  return Object.hash(runtimeType,_this.workDate,_this.status,_this.shift,_this.checkedInAt,_this.checkedOutAt,_this.lateMinutes,_this.earlyMinutes);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeAttendanceSnapshotModel;
  return 'HomeAttendanceSnapshotModel(workDate: ${_this.workDate}, status: ${_this.status}, shift: ${_this.shift}, checkedInAt: ${_this.checkedInAt}, checkedOutAt: ${_this.checkedOutAt}, lateMinutes: ${_this.lateMinutes}, earlyMinutes: ${_this.earlyMinutes})';
}


}

/// @nodoc
abstract mixin class $HomeAttendanceSnapshotModelCopyWith<$Res>  {
  factory $HomeAttendanceSnapshotModelCopyWith(HomeAttendanceSnapshotModel value, $Res Function(HomeAttendanceSnapshotModel) _then) = _$HomeAttendanceSnapshotModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? workDate,@AsString() String? status, HomeShiftModel? shift,@AsString() String? checkedInAt,@AsString() String? checkedOutAt,@AsInt() int? lateMinutes,@AsInt() int? earlyMinutes
});


$HomeShiftModelCopyWith<$Res>? get shift;

}
/// @nodoc
class _$HomeAttendanceSnapshotModelCopyWithImpl<$Res>
    implements $HomeAttendanceSnapshotModelCopyWith<$Res> {
  _$HomeAttendanceSnapshotModelCopyWithImpl(this._self, this._then);

  final HomeAttendanceSnapshotModel _self;
  final $Res Function(HomeAttendanceSnapshotModel) _then;

/// Create a copy of HomeAttendanceSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workDate = freezed,Object? status = freezed,Object? shift = freezed,Object? checkedInAt = freezed,Object? checkedOutAt = freezed,Object? lateMinutes = freezed,Object? earlyMinutes = freezed,}) {
  return _then(HomeAttendanceSnapshotModel(
workDate: freezed == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as HomeShiftModel?,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as String?,checkedOutAt: freezed == checkedOutAt ? _self.checkedOutAt : checkedOutAt // ignore: cast_nullable_to_non_nullable
as String?,lateMinutes: freezed == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int?,earlyMinutes: freezed == earlyMinutes ? _self.earlyMinutes : earlyMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of HomeAttendanceSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeShiftModelCopyWith<$Res>? get shift {
    if (_self.shift == null) {
    return null;
  }

  return $HomeShiftModelCopyWith<$Res>(_self.shift!, (value) {
    return _then(_self.copyWith(shift: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeAttendanceSnapshotModel].
extension HomeAttendanceSnapshotModelPatterns on HomeAttendanceSnapshotModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeAttendanceSnapshotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeAttendanceSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeAttendanceSnapshotModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeAttendanceSnapshotModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeAttendanceSnapshotModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeAttendanceSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? workDate, @AsString()  String? status,  HomeShiftModel? shift, @AsString()  String? checkedInAt, @AsString()  String? checkedOutAt, @AsInt()  int? lateMinutes, @AsInt()  int? earlyMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeAttendanceSnapshotModel() when $default != null:
return $default(_that.workDate,_that.status,_that.shift,_that.checkedInAt,_that.checkedOutAt,_that.lateMinutes,_that.earlyMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? workDate, @AsString()  String? status,  HomeShiftModel? shift, @AsString()  String? checkedInAt, @AsString()  String? checkedOutAt, @AsInt()  int? lateMinutes, @AsInt()  int? earlyMinutes)  $default,) {final _that = this;
switch (_that) {
case _HomeAttendanceSnapshotModel():
return $default(_that.workDate,_that.status,_that.shift,_that.checkedInAt,_that.checkedOutAt,_that.lateMinutes,_that.earlyMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? workDate, @AsString()  String? status,  HomeShiftModel? shift, @AsString()  String? checkedInAt, @AsString()  String? checkedOutAt, @AsInt()  int? lateMinutes, @AsInt()  int? earlyMinutes)?  $default,) {final _that = this;
switch (_that) {
case _HomeAttendanceSnapshotModel() when $default != null:
return $default(_that.workDate,_that.status,_that.shift,_that.checkedInAt,_that.checkedOutAt,_that.lateMinutes,_that.earlyMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeAttendanceSnapshotModel with DiagnosticableTreeMixin implements HomeAttendanceSnapshotModel {
  const _HomeAttendanceSnapshotModel({@AsString() this.workDate, @AsString() this.status, this.shift, @AsString() this.checkedInAt, @AsString() this.checkedOutAt, @AsInt() this.lateMinutes, @AsInt() this.earlyMinutes});
  factory _HomeAttendanceSnapshotModel.fromJson(Map<String, dynamic> json) => _$HomeAttendanceSnapshotModelFromJson(json);

@override@AsString() final  String? workDate;
@override@AsString() final  String? status;
@override final  HomeShiftModel? shift;
@override@AsString() final  String? checkedInAt;
@override@AsString() final  String? checkedOutAt;
@override@AsInt() final  int? lateMinutes;
@override@AsInt() final  int? earlyMinutes;

/// Create a copy of HomeAttendanceSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeAttendanceSnapshotModelCopyWith<_HomeAttendanceSnapshotModel> get copyWith => __$HomeAttendanceSnapshotModelCopyWithImpl<_HomeAttendanceSnapshotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeAttendanceSnapshotModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeAttendanceSnapshotModel'))
    ..add(DiagnosticsProperty('workDate', workDate))..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('shift', shift))..add(DiagnosticsProperty('checkedInAt', checkedInAt))..add(DiagnosticsProperty('checkedOutAt', checkedOutAt))..add(DiagnosticsProperty('lateMinutes', lateMinutes))..add(DiagnosticsProperty('earlyMinutes', earlyMinutes));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeAttendanceSnapshotModel&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.checkedInAt, checkedInAt) || other.checkedInAt == checkedInAt)&&(identical(other.checkedOutAt, checkedOutAt) || other.checkedOutAt == checkedOutAt)&&(identical(other.lateMinutes, lateMinutes) || other.lateMinutes == lateMinutes)&&(identical(other.earlyMinutes, earlyMinutes) || other.earlyMinutes == earlyMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,workDate,status,shift,checkedInAt,checkedOutAt,lateMinutes,earlyMinutes);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeAttendanceSnapshotModel(workDate: $workDate, status: $status, shift: $shift, checkedInAt: $checkedInAt, checkedOutAt: $checkedOutAt, lateMinutes: $lateMinutes, earlyMinutes: $earlyMinutes)';
}


}

/// @nodoc
abstract mixin class _$HomeAttendanceSnapshotModelCopyWith<$Res> implements $HomeAttendanceSnapshotModelCopyWith<$Res> {
  factory _$HomeAttendanceSnapshotModelCopyWith(_HomeAttendanceSnapshotModel value, $Res Function(_HomeAttendanceSnapshotModel) _then) = __$HomeAttendanceSnapshotModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? workDate,@AsString() String? status, HomeShiftModel? shift,@AsString() String? checkedInAt,@AsString() String? checkedOutAt,@AsInt() int? lateMinutes,@AsInt() int? earlyMinutes
});


@override $HomeShiftModelCopyWith<$Res>? get shift;

}
/// @nodoc
class __$HomeAttendanceSnapshotModelCopyWithImpl<$Res>
    implements _$HomeAttendanceSnapshotModelCopyWith<$Res> {
  __$HomeAttendanceSnapshotModelCopyWithImpl(this._self, this._then);

  final _HomeAttendanceSnapshotModel _self;
  final $Res Function(_HomeAttendanceSnapshotModel) _then;

/// Create a copy of HomeAttendanceSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workDate = freezed,Object? status = freezed,Object? shift = freezed,Object? checkedInAt = freezed,Object? checkedOutAt = freezed,Object? lateMinutes = freezed,Object? earlyMinutes = freezed,}) {
  return _then(_HomeAttendanceSnapshotModel(
workDate: freezed == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as HomeShiftModel?,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as String?,checkedOutAt: freezed == checkedOutAt ? _self.checkedOutAt : checkedOutAt // ignore: cast_nullable_to_non_nullable
as String?,lateMinutes: freezed == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int?,earlyMinutes: freezed == earlyMinutes ? _self.earlyMinutes : earlyMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of HomeAttendanceSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeShiftModelCopyWith<$Res>? get shift {
    if (_self.shift == null) {
    return null;
  }

  return $HomeShiftModelCopyWith<$Res>(_self.shift!, (value) {
    return _then(_self.copyWith(shift: value));
  });
}
}


/// @nodoc
mixin _$HomeShiftModel implements DiagnosticableTreeMixin {

@AsString() String? get name;@AsString() String? get startsAt;@AsString() String? get endsAt;
/// Create a copy of HomeShiftModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeShiftModelCopyWith<HomeShiftModel> get copyWith => _$HomeShiftModelCopyWithImpl<HomeShiftModel>(this as HomeShiftModel, _$identity);

  /// Serializes this HomeShiftModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeShiftModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomeShiftModel'))
    ..add(DiagnosticsProperty('name', _this.name))..add(DiagnosticsProperty('startsAt', _this.startsAt))..add(DiagnosticsProperty('endsAt', _this.endsAt));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeShiftModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeShiftModel&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeShiftModel;
  return Object.hash(runtimeType,_this.name,_this.startsAt,_this.endsAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeShiftModel;
  return 'HomeShiftModel(name: ${_this.name}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt})';
}


}

/// @nodoc
abstract mixin class $HomeShiftModelCopyWith<$Res>  {
  factory $HomeShiftModelCopyWith(HomeShiftModel value, $Res Function(HomeShiftModel) _then) = _$HomeShiftModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? name,@AsString() String? startsAt,@AsString() String? endsAt
});




}
/// @nodoc
class _$HomeShiftModelCopyWithImpl<$Res>
    implements $HomeShiftModelCopyWith<$Res> {
  _$HomeShiftModelCopyWithImpl(this._self, this._then);

  final HomeShiftModel _self;
  final $Res Function(HomeShiftModel) _then;

/// Create a copy of HomeShiftModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? startsAt = freezed,Object? endsAt = freezed,}) {
  return _then(HomeShiftModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeShiftModel].
extension HomeShiftModelPatterns on HomeShiftModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeShiftModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeShiftModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeShiftModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeShiftModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeShiftModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeShiftModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? name, @AsString()  String? startsAt, @AsString()  String? endsAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeShiftModel() when $default != null:
return $default(_that.name,_that.startsAt,_that.endsAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? name, @AsString()  String? startsAt, @AsString()  String? endsAt)  $default,) {final _that = this;
switch (_that) {
case _HomeShiftModel():
return $default(_that.name,_that.startsAt,_that.endsAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? name, @AsString()  String? startsAt, @AsString()  String? endsAt)?  $default,) {final _that = this;
switch (_that) {
case _HomeShiftModel() when $default != null:
return $default(_that.name,_that.startsAt,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeShiftModel with DiagnosticableTreeMixin implements HomeShiftModel {
  const _HomeShiftModel({@AsString() this.name, @AsString() this.startsAt, @AsString() this.endsAt});
  factory _HomeShiftModel.fromJson(Map<String, dynamic> json) => _$HomeShiftModelFromJson(json);

@override@AsString() final  String? name;
@override@AsString() final  String? startsAt;
@override@AsString() final  String? endsAt;

/// Create a copy of HomeShiftModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeShiftModelCopyWith<_HomeShiftModel> get copyWith => __$HomeShiftModelCopyWithImpl<_HomeShiftModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeShiftModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeShiftModel'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('startsAt', startsAt))..add(DiagnosticsProperty('endsAt', endsAt));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeShiftModel&&(identical(other.name, name) || other.name == name)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,startsAt,endsAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeShiftModel(name: $name, startsAt: $startsAt, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class _$HomeShiftModelCopyWith<$Res> implements $HomeShiftModelCopyWith<$Res> {
  factory _$HomeShiftModelCopyWith(_HomeShiftModel value, $Res Function(_HomeShiftModel) _then) = __$HomeShiftModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? name,@AsString() String? startsAt,@AsString() String? endsAt
});




}
/// @nodoc
class __$HomeShiftModelCopyWithImpl<$Res>
    implements _$HomeShiftModelCopyWith<$Res> {
  __$HomeShiftModelCopyWithImpl(this._self, this._then);

  final _HomeShiftModel _self;
  final $Res Function(_HomeShiftModel) _then;

/// Create a copy of HomeShiftModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? startsAt = freezed,Object? endsAt = freezed,}) {
  return _then(_HomeShiftModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$HomeLeaveSnapshotModel implements DiagnosticableTreeMixin {

 HomeLeaveBalancesModel? get balances;@AsInt() int? get permissionHoursRemaining;@AsInt() int? get pendingCount;
/// Create a copy of HomeLeaveSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeLeaveSnapshotModelCopyWith<HomeLeaveSnapshotModel> get copyWith => _$HomeLeaveSnapshotModelCopyWithImpl<HomeLeaveSnapshotModel>(this as HomeLeaveSnapshotModel, _$identity);

  /// Serializes this HomeLeaveSnapshotModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeLeaveSnapshotModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomeLeaveSnapshotModel'))
    ..add(DiagnosticsProperty('balances', _this.balances))..add(DiagnosticsProperty('permissionHoursRemaining', _this.permissionHoursRemaining))..add(DiagnosticsProperty('pendingCount', _this.pendingCount));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeLeaveSnapshotModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeLeaveSnapshotModel&&(identical(other.balances, _this.balances) || other.balances == _this.balances)&&(identical(other.permissionHoursRemaining, _this.permissionHoursRemaining) || other.permissionHoursRemaining == _this.permissionHoursRemaining)&&(identical(other.pendingCount, _this.pendingCount) || other.pendingCount == _this.pendingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeLeaveSnapshotModel;
  return Object.hash(runtimeType,_this.balances,_this.permissionHoursRemaining,_this.pendingCount);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeLeaveSnapshotModel;
  return 'HomeLeaveSnapshotModel(balances: ${_this.balances}, permissionHoursRemaining: ${_this.permissionHoursRemaining}, pendingCount: ${_this.pendingCount})';
}


}

/// @nodoc
abstract mixin class $HomeLeaveSnapshotModelCopyWith<$Res>  {
  factory $HomeLeaveSnapshotModelCopyWith(HomeLeaveSnapshotModel value, $Res Function(HomeLeaveSnapshotModel) _then) = _$HomeLeaveSnapshotModelCopyWithImpl;
@useResult
$Res call({
 HomeLeaveBalancesModel? balances,@AsInt() int? permissionHoursRemaining,@AsInt() int? pendingCount
});


$HomeLeaveBalancesModelCopyWith<$Res>? get balances;

}
/// @nodoc
class _$HomeLeaveSnapshotModelCopyWithImpl<$Res>
    implements $HomeLeaveSnapshotModelCopyWith<$Res> {
  _$HomeLeaveSnapshotModelCopyWithImpl(this._self, this._then);

  final HomeLeaveSnapshotModel _self;
  final $Res Function(HomeLeaveSnapshotModel) _then;

/// Create a copy of HomeLeaveSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? balances = freezed,Object? permissionHoursRemaining = freezed,Object? pendingCount = freezed,}) {
  return _then(HomeLeaveSnapshotModel(
balances: freezed == balances ? _self.balances : balances // ignore: cast_nullable_to_non_nullable
as HomeLeaveBalancesModel?,permissionHoursRemaining: freezed == permissionHoursRemaining ? _self.permissionHoursRemaining : permissionHoursRemaining // ignore: cast_nullable_to_non_nullable
as int?,pendingCount: freezed == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of HomeLeaveSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeLeaveBalancesModelCopyWith<$Res>? get balances {
    if (_self.balances == null) {
    return null;
  }

  return $HomeLeaveBalancesModelCopyWith<$Res>(_self.balances!, (value) {
    return _then(_self.copyWith(balances: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeLeaveSnapshotModel].
extension HomeLeaveSnapshotModelPatterns on HomeLeaveSnapshotModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeLeaveSnapshotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeLeaveSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeLeaveSnapshotModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeLeaveSnapshotModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeLeaveSnapshotModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeLeaveSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HomeLeaveBalancesModel? balances, @AsInt()  int? permissionHoursRemaining, @AsInt()  int? pendingCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeLeaveSnapshotModel() when $default != null:
return $default(_that.balances,_that.permissionHoursRemaining,_that.pendingCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HomeLeaveBalancesModel? balances, @AsInt()  int? permissionHoursRemaining, @AsInt()  int? pendingCount)  $default,) {final _that = this;
switch (_that) {
case _HomeLeaveSnapshotModel():
return $default(_that.balances,_that.permissionHoursRemaining,_that.pendingCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HomeLeaveBalancesModel? balances, @AsInt()  int? permissionHoursRemaining, @AsInt()  int? pendingCount)?  $default,) {final _that = this;
switch (_that) {
case _HomeLeaveSnapshotModel() when $default != null:
return $default(_that.balances,_that.permissionHoursRemaining,_that.pendingCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeLeaveSnapshotModel with DiagnosticableTreeMixin implements HomeLeaveSnapshotModel {
  const _HomeLeaveSnapshotModel({this.balances, @AsInt() this.permissionHoursRemaining, @AsInt() this.pendingCount});
  factory _HomeLeaveSnapshotModel.fromJson(Map<String, dynamic> json) => _$HomeLeaveSnapshotModelFromJson(json);

@override final  HomeLeaveBalancesModel? balances;
@override@AsInt() final  int? permissionHoursRemaining;
@override@AsInt() final  int? pendingCount;

/// Create a copy of HomeLeaveSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeLeaveSnapshotModelCopyWith<_HomeLeaveSnapshotModel> get copyWith => __$HomeLeaveSnapshotModelCopyWithImpl<_HomeLeaveSnapshotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeLeaveSnapshotModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeLeaveSnapshotModel'))
    ..add(DiagnosticsProperty('balances', balances))..add(DiagnosticsProperty('permissionHoursRemaining', permissionHoursRemaining))..add(DiagnosticsProperty('pendingCount', pendingCount));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeLeaveSnapshotModel&&(identical(other.balances, balances) || other.balances == balances)&&(identical(other.permissionHoursRemaining, permissionHoursRemaining) || other.permissionHoursRemaining == permissionHoursRemaining)&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,balances,permissionHoursRemaining,pendingCount);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeLeaveSnapshotModel(balances: $balances, permissionHoursRemaining: $permissionHoursRemaining, pendingCount: $pendingCount)';
}


}

/// @nodoc
abstract mixin class _$HomeLeaveSnapshotModelCopyWith<$Res> implements $HomeLeaveSnapshotModelCopyWith<$Res> {
  factory _$HomeLeaveSnapshotModelCopyWith(_HomeLeaveSnapshotModel value, $Res Function(_HomeLeaveSnapshotModel) _then) = __$HomeLeaveSnapshotModelCopyWithImpl;
@override @useResult
$Res call({
 HomeLeaveBalancesModel? balances,@AsInt() int? permissionHoursRemaining,@AsInt() int? pendingCount
});


@override $HomeLeaveBalancesModelCopyWith<$Res>? get balances;

}
/// @nodoc
class __$HomeLeaveSnapshotModelCopyWithImpl<$Res>
    implements _$HomeLeaveSnapshotModelCopyWith<$Res> {
  __$HomeLeaveSnapshotModelCopyWithImpl(this._self, this._then);

  final _HomeLeaveSnapshotModel _self;
  final $Res Function(_HomeLeaveSnapshotModel) _then;

/// Create a copy of HomeLeaveSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? balances = freezed,Object? permissionHoursRemaining = freezed,Object? pendingCount = freezed,}) {
  return _then(_HomeLeaveSnapshotModel(
balances: freezed == balances ? _self.balances : balances // ignore: cast_nullable_to_non_nullable
as HomeLeaveBalancesModel?,permissionHoursRemaining: freezed == permissionHoursRemaining ? _self.permissionHoursRemaining : permissionHoursRemaining // ignore: cast_nullable_to_non_nullable
as int?,pendingCount: freezed == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of HomeLeaveSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeLeaveBalancesModelCopyWith<$Res>? get balances {
    if (_self.balances == null) {
    return null;
  }

  return $HomeLeaveBalancesModelCopyWith<$Res>(_self.balances!, (value) {
    return _then(_self.copyWith(balances: value));
  });
}
}


/// @nodoc
mixin _$HomeLeaveBalancesModel implements DiagnosticableTreeMixin {

@AsInt() int? get regular;@AsInt() int? get sick;@AsInt() int? get emergency;
/// Create a copy of HomeLeaveBalancesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeLeaveBalancesModelCopyWith<HomeLeaveBalancesModel> get copyWith => _$HomeLeaveBalancesModelCopyWithImpl<HomeLeaveBalancesModel>(this as HomeLeaveBalancesModel, _$identity);

  /// Serializes this HomeLeaveBalancesModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeLeaveBalancesModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomeLeaveBalancesModel'))
    ..add(DiagnosticsProperty('regular', _this.regular))..add(DiagnosticsProperty('sick', _this.sick))..add(DiagnosticsProperty('emergency', _this.emergency));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeLeaveBalancesModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeLeaveBalancesModel&&(identical(other.regular, _this.regular) || other.regular == _this.regular)&&(identical(other.sick, _this.sick) || other.sick == _this.sick)&&(identical(other.emergency, _this.emergency) || other.emergency == _this.emergency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeLeaveBalancesModel;
  return Object.hash(runtimeType,_this.regular,_this.sick,_this.emergency);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeLeaveBalancesModel;
  return 'HomeLeaveBalancesModel(regular: ${_this.regular}, sick: ${_this.sick}, emergency: ${_this.emergency})';
}


}

/// @nodoc
abstract mixin class $HomeLeaveBalancesModelCopyWith<$Res>  {
  factory $HomeLeaveBalancesModelCopyWith(HomeLeaveBalancesModel value, $Res Function(HomeLeaveBalancesModel) _then) = _$HomeLeaveBalancesModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? regular,@AsInt() int? sick,@AsInt() int? emergency
});




}
/// @nodoc
class _$HomeLeaveBalancesModelCopyWithImpl<$Res>
    implements $HomeLeaveBalancesModelCopyWith<$Res> {
  _$HomeLeaveBalancesModelCopyWithImpl(this._self, this._then);

  final HomeLeaveBalancesModel _self;
  final $Res Function(HomeLeaveBalancesModel) _then;

/// Create a copy of HomeLeaveBalancesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? regular = freezed,Object? sick = freezed,Object? emergency = freezed,}) {
  return _then(HomeLeaveBalancesModel(
regular: freezed == regular ? _self.regular : regular // ignore: cast_nullable_to_non_nullable
as int?,sick: freezed == sick ? _self.sick : sick // ignore: cast_nullable_to_non_nullable
as int?,emergency: freezed == emergency ? _self.emergency : emergency // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeLeaveBalancesModel].
extension HomeLeaveBalancesModelPatterns on HomeLeaveBalancesModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeLeaveBalancesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeLeaveBalancesModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeLeaveBalancesModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeLeaveBalancesModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeLeaveBalancesModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeLeaveBalancesModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? regular, @AsInt()  int? sick, @AsInt()  int? emergency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeLeaveBalancesModel() when $default != null:
return $default(_that.regular,_that.sick,_that.emergency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? regular, @AsInt()  int? sick, @AsInt()  int? emergency)  $default,) {final _that = this;
switch (_that) {
case _HomeLeaveBalancesModel():
return $default(_that.regular,_that.sick,_that.emergency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? regular, @AsInt()  int? sick, @AsInt()  int? emergency)?  $default,) {final _that = this;
switch (_that) {
case _HomeLeaveBalancesModel() when $default != null:
return $default(_that.regular,_that.sick,_that.emergency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeLeaveBalancesModel with DiagnosticableTreeMixin implements HomeLeaveBalancesModel {
  const _HomeLeaveBalancesModel({@AsInt() this.regular, @AsInt() this.sick, @AsInt() this.emergency});
  factory _HomeLeaveBalancesModel.fromJson(Map<String, dynamic> json) => _$HomeLeaveBalancesModelFromJson(json);

@override@AsInt() final  int? regular;
@override@AsInt() final  int? sick;
@override@AsInt() final  int? emergency;

/// Create a copy of HomeLeaveBalancesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeLeaveBalancesModelCopyWith<_HomeLeaveBalancesModel> get copyWith => __$HomeLeaveBalancesModelCopyWithImpl<_HomeLeaveBalancesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeLeaveBalancesModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeLeaveBalancesModel'))
    ..add(DiagnosticsProperty('regular', regular))..add(DiagnosticsProperty('sick', sick))..add(DiagnosticsProperty('emergency', emergency));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeLeaveBalancesModel&&(identical(other.regular, regular) || other.regular == regular)&&(identical(other.sick, sick) || other.sick == sick)&&(identical(other.emergency, emergency) || other.emergency == emergency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,regular,sick,emergency);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeLeaveBalancesModel(regular: $regular, sick: $sick, emergency: $emergency)';
}


}

/// @nodoc
abstract mixin class _$HomeLeaveBalancesModelCopyWith<$Res> implements $HomeLeaveBalancesModelCopyWith<$Res> {
  factory _$HomeLeaveBalancesModelCopyWith(_HomeLeaveBalancesModel value, $Res Function(_HomeLeaveBalancesModel) _then) = __$HomeLeaveBalancesModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? regular,@AsInt() int? sick,@AsInt() int? emergency
});




}
/// @nodoc
class __$HomeLeaveBalancesModelCopyWithImpl<$Res>
    implements _$HomeLeaveBalancesModelCopyWith<$Res> {
  __$HomeLeaveBalancesModelCopyWithImpl(this._self, this._then);

  final _HomeLeaveBalancesModel _self;
  final $Res Function(_HomeLeaveBalancesModel) _then;

/// Create a copy of HomeLeaveBalancesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? regular = freezed,Object? sick = freezed,Object? emergency = freezed,}) {
  return _then(_HomeLeaveBalancesModel(
regular: freezed == regular ? _self.regular : regular // ignore: cast_nullable_to_non_nullable
as int?,sick: freezed == sick ? _self.sick : sick // ignore: cast_nullable_to_non_nullable
as int?,emergency: freezed == emergency ? _self.emergency : emergency // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$HomePayrollSnapshotModel implements DiagnosticableTreeMixin {

@AsString() String? get month;@AsString() String? get netSalary;@AsBool() bool? get hasSalary;@AsBool() bool? get snapshotMissing;
/// Create a copy of HomePayrollSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomePayrollSnapshotModelCopyWith<HomePayrollSnapshotModel> get copyWith => _$HomePayrollSnapshotModelCopyWithImpl<HomePayrollSnapshotModel>(this as HomePayrollSnapshotModel, _$identity);

  /// Serializes this HomePayrollSnapshotModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomePayrollSnapshotModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomePayrollSnapshotModel'))
    ..add(DiagnosticsProperty('month', _this.month))..add(DiagnosticsProperty('netSalary', _this.netSalary))..add(DiagnosticsProperty('hasSalary', _this.hasSalary))..add(DiagnosticsProperty('snapshotMissing', _this.snapshotMissing));
}

@override
bool operator ==(Object other) {
  final _this = this as HomePayrollSnapshotModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomePayrollSnapshotModel&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.netSalary, _this.netSalary) || other.netSalary == _this.netSalary)&&(identical(other.hasSalary, _this.hasSalary) || other.hasSalary == _this.hasSalary)&&(identical(other.snapshotMissing, _this.snapshotMissing) || other.snapshotMissing == _this.snapshotMissing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomePayrollSnapshotModel;
  return Object.hash(runtimeType,_this.month,_this.netSalary,_this.hasSalary,_this.snapshotMissing);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomePayrollSnapshotModel;
  return 'HomePayrollSnapshotModel(month: ${_this.month}, netSalary: ${_this.netSalary}, hasSalary: ${_this.hasSalary}, snapshotMissing: ${_this.snapshotMissing})';
}


}

/// @nodoc
abstract mixin class $HomePayrollSnapshotModelCopyWith<$Res>  {
  factory $HomePayrollSnapshotModelCopyWith(HomePayrollSnapshotModel value, $Res Function(HomePayrollSnapshotModel) _then) = _$HomePayrollSnapshotModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? month,@AsString() String? netSalary,@AsBool() bool? hasSalary,@AsBool() bool? snapshotMissing
});




}
/// @nodoc
class _$HomePayrollSnapshotModelCopyWithImpl<$Res>
    implements $HomePayrollSnapshotModelCopyWith<$Res> {
  _$HomePayrollSnapshotModelCopyWithImpl(this._self, this._then);

  final HomePayrollSnapshotModel _self;
  final $Res Function(HomePayrollSnapshotModel) _then;

/// Create a copy of HomePayrollSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = freezed,Object? netSalary = freezed,Object? hasSalary = freezed,Object? snapshotMissing = freezed,}) {
  return _then(HomePayrollSnapshotModel(
month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String?,netSalary: freezed == netSalary ? _self.netSalary : netSalary // ignore: cast_nullable_to_non_nullable
as String?,hasSalary: freezed == hasSalary ? _self.hasSalary : hasSalary // ignore: cast_nullable_to_non_nullable
as bool?,snapshotMissing: freezed == snapshotMissing ? _self.snapshotMissing : snapshotMissing // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomePayrollSnapshotModel].
extension HomePayrollSnapshotModelPatterns on HomePayrollSnapshotModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomePayrollSnapshotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomePayrollSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomePayrollSnapshotModel value)  $default,){
final _that = this;
switch (_that) {
case _HomePayrollSnapshotModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomePayrollSnapshotModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomePayrollSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? month, @AsString()  String? netSalary, @AsBool()  bool? hasSalary, @AsBool()  bool? snapshotMissing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomePayrollSnapshotModel() when $default != null:
return $default(_that.month,_that.netSalary,_that.hasSalary,_that.snapshotMissing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? month, @AsString()  String? netSalary, @AsBool()  bool? hasSalary, @AsBool()  bool? snapshotMissing)  $default,) {final _that = this;
switch (_that) {
case _HomePayrollSnapshotModel():
return $default(_that.month,_that.netSalary,_that.hasSalary,_that.snapshotMissing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? month, @AsString()  String? netSalary, @AsBool()  bool? hasSalary, @AsBool()  bool? snapshotMissing)?  $default,) {final _that = this;
switch (_that) {
case _HomePayrollSnapshotModel() when $default != null:
return $default(_that.month,_that.netSalary,_that.hasSalary,_that.snapshotMissing);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomePayrollSnapshotModel with DiagnosticableTreeMixin implements HomePayrollSnapshotModel {
  const _HomePayrollSnapshotModel({@AsString() this.month, @AsString() this.netSalary, @AsBool() this.hasSalary, @AsBool() this.snapshotMissing});
  factory _HomePayrollSnapshotModel.fromJson(Map<String, dynamic> json) => _$HomePayrollSnapshotModelFromJson(json);

@override@AsString() final  String? month;
@override@AsString() final  String? netSalary;
@override@AsBool() final  bool? hasSalary;
@override@AsBool() final  bool? snapshotMissing;

/// Create a copy of HomePayrollSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomePayrollSnapshotModelCopyWith<_HomePayrollSnapshotModel> get copyWith => __$HomePayrollSnapshotModelCopyWithImpl<_HomePayrollSnapshotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomePayrollSnapshotModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomePayrollSnapshotModel'))
    ..add(DiagnosticsProperty('month', month))..add(DiagnosticsProperty('netSalary', netSalary))..add(DiagnosticsProperty('hasSalary', hasSalary))..add(DiagnosticsProperty('snapshotMissing', snapshotMissing));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomePayrollSnapshotModel&&(identical(other.month, month) || other.month == month)&&(identical(other.netSalary, netSalary) || other.netSalary == netSalary)&&(identical(other.hasSalary, hasSalary) || other.hasSalary == hasSalary)&&(identical(other.snapshotMissing, snapshotMissing) || other.snapshotMissing == snapshotMissing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,month,netSalary,hasSalary,snapshotMissing);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomePayrollSnapshotModel(month: $month, netSalary: $netSalary, hasSalary: $hasSalary, snapshotMissing: $snapshotMissing)';
}


}

/// @nodoc
abstract mixin class _$HomePayrollSnapshotModelCopyWith<$Res> implements $HomePayrollSnapshotModelCopyWith<$Res> {
  factory _$HomePayrollSnapshotModelCopyWith(_HomePayrollSnapshotModel value, $Res Function(_HomePayrollSnapshotModel) _then) = __$HomePayrollSnapshotModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? month,@AsString() String? netSalary,@AsBool() bool? hasSalary,@AsBool() bool? snapshotMissing
});




}
/// @nodoc
class __$HomePayrollSnapshotModelCopyWithImpl<$Res>
    implements _$HomePayrollSnapshotModelCopyWith<$Res> {
  __$HomePayrollSnapshotModelCopyWithImpl(this._self, this._then);

  final _HomePayrollSnapshotModel _self;
  final $Res Function(_HomePayrollSnapshotModel) _then;

/// Create a copy of HomePayrollSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = freezed,Object? netSalary = freezed,Object? hasSalary = freezed,Object? snapshotMissing = freezed,}) {
  return _then(_HomePayrollSnapshotModel(
month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String?,netSalary: freezed == netSalary ? _self.netSalary : netSalary // ignore: cast_nullable_to_non_nullable
as String?,hasSalary: freezed == hasSalary ? _self.hasSalary : hasSalary // ignore: cast_nullable_to_non_nullable
as bool?,snapshotMissing: freezed == snapshotMissing ? _self.snapshotMissing : snapshotMissing // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$HomeSalesTargetsSnapshotModel implements DiagnosticableTreeMixin {

@AsInt() int? get assigned;@AsInt() int? get current;@AsInt() int? get notLinked;@AsInt() int? get met;
/// Create a copy of HomeSalesTargetsSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeSalesTargetsSnapshotModelCopyWith<HomeSalesTargetsSnapshotModel> get copyWith => _$HomeSalesTargetsSnapshotModelCopyWithImpl<HomeSalesTargetsSnapshotModel>(this as HomeSalesTargetsSnapshotModel, _$identity);

  /// Serializes this HomeSalesTargetsSnapshotModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeSalesTargetsSnapshotModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomeSalesTargetsSnapshotModel'))
    ..add(DiagnosticsProperty('assigned', _this.assigned))..add(DiagnosticsProperty('current', _this.current))..add(DiagnosticsProperty('notLinked', _this.notLinked))..add(DiagnosticsProperty('met', _this.met));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeSalesTargetsSnapshotModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeSalesTargetsSnapshotModel&&(identical(other.assigned, _this.assigned) || other.assigned == _this.assigned)&&(identical(other.current, _this.current) || other.current == _this.current)&&(identical(other.notLinked, _this.notLinked) || other.notLinked == _this.notLinked)&&(identical(other.met, _this.met) || other.met == _this.met));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeSalesTargetsSnapshotModel;
  return Object.hash(runtimeType,_this.assigned,_this.current,_this.notLinked,_this.met);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeSalesTargetsSnapshotModel;
  return 'HomeSalesTargetsSnapshotModel(assigned: ${_this.assigned}, current: ${_this.current}, notLinked: ${_this.notLinked}, met: ${_this.met})';
}


}

/// @nodoc
abstract mixin class $HomeSalesTargetsSnapshotModelCopyWith<$Res>  {
  factory $HomeSalesTargetsSnapshotModelCopyWith(HomeSalesTargetsSnapshotModel value, $Res Function(HomeSalesTargetsSnapshotModel) _then) = _$HomeSalesTargetsSnapshotModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? assigned,@AsInt() int? current,@AsInt() int? notLinked,@AsInt() int? met
});




}
/// @nodoc
class _$HomeSalesTargetsSnapshotModelCopyWithImpl<$Res>
    implements $HomeSalesTargetsSnapshotModelCopyWith<$Res> {
  _$HomeSalesTargetsSnapshotModelCopyWithImpl(this._self, this._then);

  final HomeSalesTargetsSnapshotModel _self;
  final $Res Function(HomeSalesTargetsSnapshotModel) _then;

/// Create a copy of HomeSalesTargetsSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? assigned = freezed,Object? current = freezed,Object? notLinked = freezed,Object? met = freezed,}) {
  return _then(HomeSalesTargetsSnapshotModel(
assigned: freezed == assigned ? _self.assigned : assigned // ignore: cast_nullable_to_non_nullable
as int?,current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int?,notLinked: freezed == notLinked ? _self.notLinked : notLinked // ignore: cast_nullable_to_non_nullable
as int?,met: freezed == met ? _self.met : met // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeSalesTargetsSnapshotModel].
extension HomeSalesTargetsSnapshotModelPatterns on HomeSalesTargetsSnapshotModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeSalesTargetsSnapshotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeSalesTargetsSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeSalesTargetsSnapshotModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeSalesTargetsSnapshotModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeSalesTargetsSnapshotModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeSalesTargetsSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? assigned, @AsInt()  int? current, @AsInt()  int? notLinked, @AsInt()  int? met)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeSalesTargetsSnapshotModel() when $default != null:
return $default(_that.assigned,_that.current,_that.notLinked,_that.met);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? assigned, @AsInt()  int? current, @AsInt()  int? notLinked, @AsInt()  int? met)  $default,) {final _that = this;
switch (_that) {
case _HomeSalesTargetsSnapshotModel():
return $default(_that.assigned,_that.current,_that.notLinked,_that.met);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? assigned, @AsInt()  int? current, @AsInt()  int? notLinked, @AsInt()  int? met)?  $default,) {final _that = this;
switch (_that) {
case _HomeSalesTargetsSnapshotModel() when $default != null:
return $default(_that.assigned,_that.current,_that.notLinked,_that.met);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeSalesTargetsSnapshotModel with DiagnosticableTreeMixin implements HomeSalesTargetsSnapshotModel {
  const _HomeSalesTargetsSnapshotModel({@AsInt() this.assigned, @AsInt() this.current, @AsInt() this.notLinked, @AsInt() this.met});
  factory _HomeSalesTargetsSnapshotModel.fromJson(Map<String, dynamic> json) => _$HomeSalesTargetsSnapshotModelFromJson(json);

@override@AsInt() final  int? assigned;
@override@AsInt() final  int? current;
@override@AsInt() final  int? notLinked;
@override@AsInt() final  int? met;

/// Create a copy of HomeSalesTargetsSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeSalesTargetsSnapshotModelCopyWith<_HomeSalesTargetsSnapshotModel> get copyWith => __$HomeSalesTargetsSnapshotModelCopyWithImpl<_HomeSalesTargetsSnapshotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeSalesTargetsSnapshotModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeSalesTargetsSnapshotModel'))
    ..add(DiagnosticsProperty('assigned', assigned))..add(DiagnosticsProperty('current', current))..add(DiagnosticsProperty('notLinked', notLinked))..add(DiagnosticsProperty('met', met));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeSalesTargetsSnapshotModel&&(identical(other.assigned, assigned) || other.assigned == assigned)&&(identical(other.current, current) || other.current == current)&&(identical(other.notLinked, notLinked) || other.notLinked == notLinked)&&(identical(other.met, met) || other.met == met));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,assigned,current,notLinked,met);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeSalesTargetsSnapshotModel(assigned: $assigned, current: $current, notLinked: $notLinked, met: $met)';
}


}

/// @nodoc
abstract mixin class _$HomeSalesTargetsSnapshotModelCopyWith<$Res> implements $HomeSalesTargetsSnapshotModelCopyWith<$Res> {
  factory _$HomeSalesTargetsSnapshotModelCopyWith(_HomeSalesTargetsSnapshotModel value, $Res Function(_HomeSalesTargetsSnapshotModel) _then) = __$HomeSalesTargetsSnapshotModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? assigned,@AsInt() int? current,@AsInt() int? notLinked,@AsInt() int? met
});




}
/// @nodoc
class __$HomeSalesTargetsSnapshotModelCopyWithImpl<$Res>
    implements _$HomeSalesTargetsSnapshotModelCopyWith<$Res> {
  __$HomeSalesTargetsSnapshotModelCopyWithImpl(this._self, this._then);

  final _HomeSalesTargetsSnapshotModel _self;
  final $Res Function(_HomeSalesTargetsSnapshotModel) _then;

/// Create a copy of HomeSalesTargetsSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assigned = freezed,Object? current = freezed,Object? notLinked = freezed,Object? met = freezed,}) {
  return _then(_HomeSalesTargetsSnapshotModel(
assigned: freezed == assigned ? _self.assigned : assigned // ignore: cast_nullable_to_non_nullable
as int?,current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int?,notLinked: freezed == notLinked ? _self.notLinked : notLinked // ignore: cast_nullable_to_non_nullable
as int?,met: freezed == met ? _self.met : met // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$HomeNotificationsSnapshotModel implements DiagnosticableTreeMixin {

@AsInt() int? get unreadCount;
/// Create a copy of HomeNotificationsSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeNotificationsSnapshotModelCopyWith<HomeNotificationsSnapshotModel> get copyWith => _$HomeNotificationsSnapshotModelCopyWithImpl<HomeNotificationsSnapshotModel>(this as HomeNotificationsSnapshotModel, _$identity);

  /// Serializes this HomeNotificationsSnapshotModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HomeNotificationsSnapshotModel;
  properties
    ..add(DiagnosticsProperty('type', 'HomeNotificationsSnapshotModel'))
    ..add(DiagnosticsProperty('unreadCount', _this.unreadCount));
}

@override
bool operator ==(Object other) {
  final _this = this as HomeNotificationsSnapshotModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeNotificationsSnapshotModel&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeNotificationsSnapshotModel;
  return Object.hash(runtimeType,_this.unreadCount);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HomeNotificationsSnapshotModel;
  return 'HomeNotificationsSnapshotModel(unreadCount: ${_this.unreadCount})';
}


}

/// @nodoc
abstract mixin class $HomeNotificationsSnapshotModelCopyWith<$Res>  {
  factory $HomeNotificationsSnapshotModelCopyWith(HomeNotificationsSnapshotModel value, $Res Function(HomeNotificationsSnapshotModel) _then) = _$HomeNotificationsSnapshotModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? unreadCount
});




}
/// @nodoc
class _$HomeNotificationsSnapshotModelCopyWithImpl<$Res>
    implements $HomeNotificationsSnapshotModelCopyWith<$Res> {
  _$HomeNotificationsSnapshotModelCopyWithImpl(this._self, this._then);

  final HomeNotificationsSnapshotModel _self;
  final $Res Function(HomeNotificationsSnapshotModel) _then;

/// Create a copy of HomeNotificationsSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unreadCount = freezed,}) {
  return _then(HomeNotificationsSnapshotModel(
unreadCount: freezed == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeNotificationsSnapshotModel].
extension HomeNotificationsSnapshotModelPatterns on HomeNotificationsSnapshotModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeNotificationsSnapshotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeNotificationsSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeNotificationsSnapshotModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeNotificationsSnapshotModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeNotificationsSnapshotModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeNotificationsSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? unreadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeNotificationsSnapshotModel() when $default != null:
return $default(_that.unreadCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? unreadCount)  $default,) {final _that = this;
switch (_that) {
case _HomeNotificationsSnapshotModel():
return $default(_that.unreadCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? unreadCount)?  $default,) {final _that = this;
switch (_that) {
case _HomeNotificationsSnapshotModel() when $default != null:
return $default(_that.unreadCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeNotificationsSnapshotModel with DiagnosticableTreeMixin implements HomeNotificationsSnapshotModel {
  const _HomeNotificationsSnapshotModel({@AsInt() this.unreadCount});
  factory _HomeNotificationsSnapshotModel.fromJson(Map<String, dynamic> json) => _$HomeNotificationsSnapshotModelFromJson(json);

@override@AsInt() final  int? unreadCount;

/// Create a copy of HomeNotificationsSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeNotificationsSnapshotModelCopyWith<_HomeNotificationsSnapshotModel> get copyWith => __$HomeNotificationsSnapshotModelCopyWithImpl<_HomeNotificationsSnapshotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeNotificationsSnapshotModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HomeNotificationsSnapshotModel'))
    ..add(DiagnosticsProperty('unreadCount', unreadCount));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeNotificationsSnapshotModel&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,unreadCount);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HomeNotificationsSnapshotModel(unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class _$HomeNotificationsSnapshotModelCopyWith<$Res> implements $HomeNotificationsSnapshotModelCopyWith<$Res> {
  factory _$HomeNotificationsSnapshotModelCopyWith(_HomeNotificationsSnapshotModel value, $Res Function(_HomeNotificationsSnapshotModel) _then) = __$HomeNotificationsSnapshotModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? unreadCount
});




}
/// @nodoc
class __$HomeNotificationsSnapshotModelCopyWithImpl<$Res>
    implements _$HomeNotificationsSnapshotModelCopyWith<$Res> {
  __$HomeNotificationsSnapshotModelCopyWithImpl(this._self, this._then);

  final _HomeNotificationsSnapshotModel _self;
  final $Res Function(_HomeNotificationsSnapshotModel) _then;

/// Create a copy of HomeNotificationsSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unreadCount = freezed,}) {
  return _then(_HomeNotificationsSnapshotModel(
unreadCount: freezed == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
