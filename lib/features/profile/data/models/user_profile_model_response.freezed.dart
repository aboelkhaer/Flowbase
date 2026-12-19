// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProfileModelResponse implements DiagnosticableTreeMixin {

 ProfilePersonalDataModel? get personalData; ProfileWalletModel? get wallet; ProfileAttendanceModel? get attendance; ProfileVacationsModel? get vacations; ProfileErrorsModel? get errors; ProfilePercentageModel? get percentage; ProfileTeamPerformanceModel? get teamPerformance;
/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileModelResponseCopyWith<UserProfileModelResponse> get copyWith => _$UserProfileModelResponseCopyWithImpl<UserProfileModelResponse>(this as UserProfileModelResponse, _$identity);

  /// Serializes this UserProfileModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as UserProfileModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'UserProfileModelResponse'))
    ..add(DiagnosticsProperty('personalData', _this.personalData))..add(DiagnosticsProperty('wallet', _this.wallet))..add(DiagnosticsProperty('attendance', _this.attendance))..add(DiagnosticsProperty('vacations', _this.vacations))..add(DiagnosticsProperty('errors', _this.errors))..add(DiagnosticsProperty('percentage', _this.percentage))..add(DiagnosticsProperty('teamPerformance', _this.teamPerformance));
}

@override
bool operator ==(Object other) {
  final _this = this as UserProfileModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfileModelResponse&&(identical(other.personalData, _this.personalData) || other.personalData == _this.personalData)&&(identical(other.wallet, _this.wallet) || other.wallet == _this.wallet)&&(identical(other.attendance, _this.attendance) || other.attendance == _this.attendance)&&(identical(other.vacations, _this.vacations) || other.vacations == _this.vacations)&&(identical(other.errors, _this.errors) || other.errors == _this.errors)&&(identical(other.percentage, _this.percentage) || other.percentage == _this.percentage)&&(identical(other.teamPerformance, _this.teamPerformance) || other.teamPerformance == _this.teamPerformance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserProfileModelResponse;
  return Object.hash(runtimeType,_this.personalData,_this.wallet,_this.attendance,_this.vacations,_this.errors,_this.percentage,_this.teamPerformance);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as UserProfileModelResponse;
  return 'UserProfileModelResponse(personalData: ${_this.personalData}, wallet: ${_this.wallet}, attendance: ${_this.attendance}, vacations: ${_this.vacations}, errors: ${_this.errors}, percentage: ${_this.percentage}, teamPerformance: ${_this.teamPerformance})';
}


}

/// @nodoc
abstract mixin class $UserProfileModelResponseCopyWith<$Res>  {
  factory $UserProfileModelResponseCopyWith(UserProfileModelResponse value, $Res Function(UserProfileModelResponse) _then) = _$UserProfileModelResponseCopyWithImpl;
@useResult
$Res call({
 ProfilePersonalDataModel? personalData, ProfileWalletModel? wallet, ProfileAttendanceModel? attendance, ProfileVacationsModel? vacations, ProfileErrorsModel? errors, ProfilePercentageModel? percentage, ProfileTeamPerformanceModel? teamPerformance
});


$ProfilePersonalDataModelCopyWith<$Res>? get personalData;$ProfileWalletModelCopyWith<$Res>? get wallet;$ProfileAttendanceModelCopyWith<$Res>? get attendance;$ProfileVacationsModelCopyWith<$Res>? get vacations;$ProfileErrorsModelCopyWith<$Res>? get errors;$ProfilePercentageModelCopyWith<$Res>? get percentage;$ProfileTeamPerformanceModelCopyWith<$Res>? get teamPerformance;

}
/// @nodoc
class _$UserProfileModelResponseCopyWithImpl<$Res>
    implements $UserProfileModelResponseCopyWith<$Res> {
  _$UserProfileModelResponseCopyWithImpl(this._self, this._then);

  final UserProfileModelResponse _self;
  final $Res Function(UserProfileModelResponse) _then;

/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? personalData = freezed,Object? wallet = freezed,Object? attendance = freezed,Object? vacations = freezed,Object? errors = freezed,Object? percentage = freezed,Object? teamPerformance = freezed,}) {
  return _then(UserProfileModelResponse(
personalData: freezed == personalData ? _self.personalData : personalData // ignore: cast_nullable_to_non_nullable
as ProfilePersonalDataModel?,wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as ProfileWalletModel?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as ProfileAttendanceModel?,vacations: freezed == vacations ? _self.vacations : vacations // ignore: cast_nullable_to_non_nullable
as ProfileVacationsModel?,errors: freezed == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as ProfileErrorsModel?,percentage: freezed == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as ProfilePercentageModel?,teamPerformance: freezed == teamPerformance ? _self.teamPerformance : teamPerformance // ignore: cast_nullable_to_non_nullable
as ProfileTeamPerformanceModel?,
  ));
}
/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfilePersonalDataModelCopyWith<$Res>? get personalData {
    if (_self.personalData == null) {
    return null;
  }

  return $ProfilePersonalDataModelCopyWith<$Res>(_self.personalData!, (value) {
    return _then(_self.copyWith(personalData: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileWalletModelCopyWith<$Res>? get wallet {
    if (_self.wallet == null) {
    return null;
  }

  return $ProfileWalletModelCopyWith<$Res>(_self.wallet!, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileAttendanceModelCopyWith<$Res>? get attendance {
    if (_self.attendance == null) {
    return null;
  }

  return $ProfileAttendanceModelCopyWith<$Res>(_self.attendance!, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileVacationsModelCopyWith<$Res>? get vacations {
    if (_self.vacations == null) {
    return null;
  }

  return $ProfileVacationsModelCopyWith<$Res>(_self.vacations!, (value) {
    return _then(_self.copyWith(vacations: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileErrorsModelCopyWith<$Res>? get errors {
    if (_self.errors == null) {
    return null;
  }

  return $ProfileErrorsModelCopyWith<$Res>(_self.errors!, (value) {
    return _then(_self.copyWith(errors: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfilePercentageModelCopyWith<$Res>? get percentage {
    if (_self.percentage == null) {
    return null;
  }

  return $ProfilePercentageModelCopyWith<$Res>(_self.percentage!, (value) {
    return _then(_self.copyWith(percentage: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileTeamPerformanceModelCopyWith<$Res>? get teamPerformance {
    if (_self.teamPerformance == null) {
    return null;
  }

  return $ProfileTeamPerformanceModelCopyWith<$Res>(_self.teamPerformance!, (value) {
    return _then(_self.copyWith(teamPerformance: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserProfileModelResponse].
extension UserProfileModelResponsePatterns on UserProfileModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProfileModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProfileModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProfileModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _UserProfileModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProfileModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _UserProfileModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProfilePersonalDataModel? personalData,  ProfileWalletModel? wallet,  ProfileAttendanceModel? attendance,  ProfileVacationsModel? vacations,  ProfileErrorsModel? errors,  ProfilePercentageModel? percentage,  ProfileTeamPerformanceModel? teamPerformance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProfileModelResponse() when $default != null:
return $default(_that.personalData,_that.wallet,_that.attendance,_that.vacations,_that.errors,_that.percentage,_that.teamPerformance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProfilePersonalDataModel? personalData,  ProfileWalletModel? wallet,  ProfileAttendanceModel? attendance,  ProfileVacationsModel? vacations,  ProfileErrorsModel? errors,  ProfilePercentageModel? percentage,  ProfileTeamPerformanceModel? teamPerformance)  $default,) {final _that = this;
switch (_that) {
case _UserProfileModelResponse():
return $default(_that.personalData,_that.wallet,_that.attendance,_that.vacations,_that.errors,_that.percentage,_that.teamPerformance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProfilePersonalDataModel? personalData,  ProfileWalletModel? wallet,  ProfileAttendanceModel? attendance,  ProfileVacationsModel? vacations,  ProfileErrorsModel? errors,  ProfilePercentageModel? percentage,  ProfileTeamPerformanceModel? teamPerformance)?  $default,) {final _that = this;
switch (_that) {
case _UserProfileModelResponse() when $default != null:
return $default(_that.personalData,_that.wallet,_that.attendance,_that.vacations,_that.errors,_that.percentage,_that.teamPerformance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProfileModelResponse with DiagnosticableTreeMixin implements UserProfileModelResponse {
  const _UserProfileModelResponse({this.personalData, this.wallet, this.attendance, this.vacations, this.errors, this.percentage, this.teamPerformance});
  factory _UserProfileModelResponse.fromJson(Map<String, dynamic> json) => _$UserProfileModelResponseFromJson(json);

@override final  ProfilePersonalDataModel? personalData;
@override final  ProfileWalletModel? wallet;
@override final  ProfileAttendanceModel? attendance;
@override final  ProfileVacationsModel? vacations;
@override final  ProfileErrorsModel? errors;
@override final  ProfilePercentageModel? percentage;
@override final  ProfileTeamPerformanceModel? teamPerformance;

/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProfileModelResponseCopyWith<_UserProfileModelResponse> get copyWith => __$UserProfileModelResponseCopyWithImpl<_UserProfileModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProfileModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'UserProfileModelResponse'))
    ..add(DiagnosticsProperty('personalData', personalData))..add(DiagnosticsProperty('wallet', wallet))..add(DiagnosticsProperty('attendance', attendance))..add(DiagnosticsProperty('vacations', vacations))..add(DiagnosticsProperty('errors', errors))..add(DiagnosticsProperty('percentage', percentage))..add(DiagnosticsProperty('teamPerformance', teamPerformance));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProfileModelResponse&&(identical(other.personalData, personalData) || other.personalData == personalData)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.attendance, attendance) || other.attendance == attendance)&&(identical(other.vacations, vacations) || other.vacations == vacations)&&(identical(other.errors, errors) || other.errors == errors)&&(identical(other.percentage, percentage) || other.percentage == percentage)&&(identical(other.teamPerformance, teamPerformance) || other.teamPerformance == teamPerformance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,personalData,wallet,attendance,vacations,errors,percentage,teamPerformance);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'UserProfileModelResponse(personalData: $personalData, wallet: $wallet, attendance: $attendance, vacations: $vacations, errors: $errors, percentage: $percentage, teamPerformance: $teamPerformance)';
}


}

/// @nodoc
abstract mixin class _$UserProfileModelResponseCopyWith<$Res> implements $UserProfileModelResponseCopyWith<$Res> {
  factory _$UserProfileModelResponseCopyWith(_UserProfileModelResponse value, $Res Function(_UserProfileModelResponse) _then) = __$UserProfileModelResponseCopyWithImpl;
@override @useResult
$Res call({
 ProfilePersonalDataModel? personalData, ProfileWalletModel? wallet, ProfileAttendanceModel? attendance, ProfileVacationsModel? vacations, ProfileErrorsModel? errors, ProfilePercentageModel? percentage, ProfileTeamPerformanceModel? teamPerformance
});


@override $ProfilePersonalDataModelCopyWith<$Res>? get personalData;@override $ProfileWalletModelCopyWith<$Res>? get wallet;@override $ProfileAttendanceModelCopyWith<$Res>? get attendance;@override $ProfileVacationsModelCopyWith<$Res>? get vacations;@override $ProfileErrorsModelCopyWith<$Res>? get errors;@override $ProfilePercentageModelCopyWith<$Res>? get percentage;@override $ProfileTeamPerformanceModelCopyWith<$Res>? get teamPerformance;

}
/// @nodoc
class __$UserProfileModelResponseCopyWithImpl<$Res>
    implements _$UserProfileModelResponseCopyWith<$Res> {
  __$UserProfileModelResponseCopyWithImpl(this._self, this._then);

  final _UserProfileModelResponse _self;
  final $Res Function(_UserProfileModelResponse) _then;

/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? personalData = freezed,Object? wallet = freezed,Object? attendance = freezed,Object? vacations = freezed,Object? errors = freezed,Object? percentage = freezed,Object? teamPerformance = freezed,}) {
  return _then(_UserProfileModelResponse(
personalData: freezed == personalData ? _self.personalData : personalData // ignore: cast_nullable_to_non_nullable
as ProfilePersonalDataModel?,wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as ProfileWalletModel?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as ProfileAttendanceModel?,vacations: freezed == vacations ? _self.vacations : vacations // ignore: cast_nullable_to_non_nullable
as ProfileVacationsModel?,errors: freezed == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as ProfileErrorsModel?,percentage: freezed == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as ProfilePercentageModel?,teamPerformance: freezed == teamPerformance ? _self.teamPerformance : teamPerformance // ignore: cast_nullable_to_non_nullable
as ProfileTeamPerformanceModel?,
  ));
}

/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfilePersonalDataModelCopyWith<$Res>? get personalData {
    if (_self.personalData == null) {
    return null;
  }

  return $ProfilePersonalDataModelCopyWith<$Res>(_self.personalData!, (value) {
    return _then(_self.copyWith(personalData: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileWalletModelCopyWith<$Res>? get wallet {
    if (_self.wallet == null) {
    return null;
  }

  return $ProfileWalletModelCopyWith<$Res>(_self.wallet!, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileAttendanceModelCopyWith<$Res>? get attendance {
    if (_self.attendance == null) {
    return null;
  }

  return $ProfileAttendanceModelCopyWith<$Res>(_self.attendance!, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileVacationsModelCopyWith<$Res>? get vacations {
    if (_self.vacations == null) {
    return null;
  }

  return $ProfileVacationsModelCopyWith<$Res>(_self.vacations!, (value) {
    return _then(_self.copyWith(vacations: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileErrorsModelCopyWith<$Res>? get errors {
    if (_self.errors == null) {
    return null;
  }

  return $ProfileErrorsModelCopyWith<$Res>(_self.errors!, (value) {
    return _then(_self.copyWith(errors: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfilePercentageModelCopyWith<$Res>? get percentage {
    if (_self.percentage == null) {
    return null;
  }

  return $ProfilePercentageModelCopyWith<$Res>(_self.percentage!, (value) {
    return _then(_self.copyWith(percentage: value));
  });
}/// Create a copy of UserProfileModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileTeamPerformanceModelCopyWith<$Res>? get teamPerformance {
    if (_self.teamPerformance == null) {
    return null;
  }

  return $ProfileTeamPerformanceModelCopyWith<$Res>(_self.teamPerformance!, (value) {
    return _then(_self.copyWith(teamPerformance: value));
  });
}
}


/// @nodoc
mixin _$ProfilePersonalDataModel implements DiagnosticableTreeMixin {

@AsString() String? get name;@AsString() String? get sectionName;@AsString() String? get site;@AsString() String? get email;@AsString() String? get birthdayDate;@AsString() String? get joinDate;@AsString() String? get address;@AsString() String? get phone;@AsString() String? get gender;@AsString() String? get status;@AsString() String? get profileImage;
/// Create a copy of ProfilePersonalDataModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfilePersonalDataModelCopyWith<ProfilePersonalDataModel> get copyWith => _$ProfilePersonalDataModelCopyWithImpl<ProfilePersonalDataModel>(this as ProfilePersonalDataModel, _$identity);

  /// Serializes this ProfilePersonalDataModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ProfilePersonalDataModel;
  properties
    ..add(DiagnosticsProperty('type', 'ProfilePersonalDataModel'))
    ..add(DiagnosticsProperty('name', _this.name))..add(DiagnosticsProperty('sectionName', _this.sectionName))..add(DiagnosticsProperty('site', _this.site))..add(DiagnosticsProperty('email', _this.email))..add(DiagnosticsProperty('birthdayDate', _this.birthdayDate))..add(DiagnosticsProperty('joinDate', _this.joinDate))..add(DiagnosticsProperty('address', _this.address))..add(DiagnosticsProperty('phone', _this.phone))..add(DiagnosticsProperty('gender', _this.gender))..add(DiagnosticsProperty('status', _this.status))..add(DiagnosticsProperty('profileImage', _this.profileImage));
}

@override
bool operator ==(Object other) {
  final _this = this as ProfilePersonalDataModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfilePersonalDataModel&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sectionName, _this.sectionName) || other.sectionName == _this.sectionName)&&(identical(other.site, _this.site) || other.site == _this.site)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.birthdayDate, _this.birthdayDate) || other.birthdayDate == _this.birthdayDate)&&(identical(other.joinDate, _this.joinDate) || other.joinDate == _this.joinDate)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.profileImage, _this.profileImage) || other.profileImage == _this.profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfilePersonalDataModel;
  return Object.hash(runtimeType,_this.name,_this.sectionName,_this.site,_this.email,_this.birthdayDate,_this.joinDate,_this.address,_this.phone,_this.gender,_this.status,_this.profileImage);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ProfilePersonalDataModel;
  return 'ProfilePersonalDataModel(name: ${_this.name}, sectionName: ${_this.sectionName}, site: ${_this.site}, email: ${_this.email}, birthdayDate: ${_this.birthdayDate}, joinDate: ${_this.joinDate}, address: ${_this.address}, phone: ${_this.phone}, gender: ${_this.gender}, status: ${_this.status}, profileImage: ${_this.profileImage})';
}


}

/// @nodoc
abstract mixin class $ProfilePersonalDataModelCopyWith<$Res>  {
  factory $ProfilePersonalDataModelCopyWith(ProfilePersonalDataModel value, $Res Function(ProfilePersonalDataModel) _then) = _$ProfilePersonalDataModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? name,@AsString() String? sectionName,@AsString() String? site,@AsString() String? email,@AsString() String? birthdayDate,@AsString() String? joinDate,@AsString() String? address,@AsString() String? phone,@AsString() String? gender,@AsString() String? status,@AsString() String? profileImage
});




}
/// @nodoc
class _$ProfilePersonalDataModelCopyWithImpl<$Res>
    implements $ProfilePersonalDataModelCopyWith<$Res> {
  _$ProfilePersonalDataModelCopyWithImpl(this._self, this._then);

  final ProfilePersonalDataModel _self;
  final $Res Function(ProfilePersonalDataModel) _then;

/// Create a copy of ProfilePersonalDataModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? sectionName = freezed,Object? site = freezed,Object? email = freezed,Object? birthdayDate = freezed,Object? joinDate = freezed,Object? address = freezed,Object? phone = freezed,Object? gender = freezed,Object? status = freezed,Object? profileImage = freezed,}) {
  return _then(ProfilePersonalDataModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,site: freezed == site ? _self.site : site // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,birthdayDate: freezed == birthdayDate ? _self.birthdayDate : birthdayDate // ignore: cast_nullable_to_non_nullable
as String?,joinDate: freezed == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfilePersonalDataModel].
extension ProfilePersonalDataModelPatterns on ProfilePersonalDataModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfilePersonalDataModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfilePersonalDataModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfilePersonalDataModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfilePersonalDataModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfilePersonalDataModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfilePersonalDataModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? name, @AsString()  String? sectionName, @AsString()  String? site, @AsString()  String? email, @AsString()  String? birthdayDate, @AsString()  String? joinDate, @AsString()  String? address, @AsString()  String? phone, @AsString()  String? gender, @AsString()  String? status, @AsString()  String? profileImage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfilePersonalDataModel() when $default != null:
return $default(_that.name,_that.sectionName,_that.site,_that.email,_that.birthdayDate,_that.joinDate,_that.address,_that.phone,_that.gender,_that.status,_that.profileImage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? name, @AsString()  String? sectionName, @AsString()  String? site, @AsString()  String? email, @AsString()  String? birthdayDate, @AsString()  String? joinDate, @AsString()  String? address, @AsString()  String? phone, @AsString()  String? gender, @AsString()  String? status, @AsString()  String? profileImage)  $default,) {final _that = this;
switch (_that) {
case _ProfilePersonalDataModel():
return $default(_that.name,_that.sectionName,_that.site,_that.email,_that.birthdayDate,_that.joinDate,_that.address,_that.phone,_that.gender,_that.status,_that.profileImage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? name, @AsString()  String? sectionName, @AsString()  String? site, @AsString()  String? email, @AsString()  String? birthdayDate, @AsString()  String? joinDate, @AsString()  String? address, @AsString()  String? phone, @AsString()  String? gender, @AsString()  String? status, @AsString()  String? profileImage)?  $default,) {final _that = this;
switch (_that) {
case _ProfilePersonalDataModel() when $default != null:
return $default(_that.name,_that.sectionName,_that.site,_that.email,_that.birthdayDate,_that.joinDate,_that.address,_that.phone,_that.gender,_that.status,_that.profileImage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfilePersonalDataModel with DiagnosticableTreeMixin implements ProfilePersonalDataModel {
  const _ProfilePersonalDataModel({@AsString() this.name, @AsString() this.sectionName, @AsString() this.site, @AsString() this.email, @AsString() this.birthdayDate, @AsString() this.joinDate, @AsString() this.address, @AsString() this.phone, @AsString() this.gender, @AsString() this.status, @AsString() this.profileImage});
  factory _ProfilePersonalDataModel.fromJson(Map<String, dynamic> json) => _$ProfilePersonalDataModelFromJson(json);

@override@AsString() final  String? name;
@override@AsString() final  String? sectionName;
@override@AsString() final  String? site;
@override@AsString() final  String? email;
@override@AsString() final  String? birthdayDate;
@override@AsString() final  String? joinDate;
@override@AsString() final  String? address;
@override@AsString() final  String? phone;
@override@AsString() final  String? gender;
@override@AsString() final  String? status;
@override@AsString() final  String? profileImage;

/// Create a copy of ProfilePersonalDataModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfilePersonalDataModelCopyWith<_ProfilePersonalDataModel> get copyWith => __$ProfilePersonalDataModelCopyWithImpl<_ProfilePersonalDataModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfilePersonalDataModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ProfilePersonalDataModel'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('sectionName', sectionName))..add(DiagnosticsProperty('site', site))..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('birthdayDate', birthdayDate))..add(DiagnosticsProperty('joinDate', joinDate))..add(DiagnosticsProperty('address', address))..add(DiagnosticsProperty('phone', phone))..add(DiagnosticsProperty('gender', gender))..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('profileImage', profileImage));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfilePersonalDataModel&&(identical(other.name, name) || other.name == name)&&(identical(other.sectionName, sectionName) || other.sectionName == sectionName)&&(identical(other.site, site) || other.site == site)&&(identical(other.email, email) || other.email == email)&&(identical(other.birthdayDate, birthdayDate) || other.birthdayDate == birthdayDate)&&(identical(other.joinDate, joinDate) || other.joinDate == joinDate)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.status, status) || other.status == status)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,sectionName,site,email,birthdayDate,joinDate,address,phone,gender,status,profileImage);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ProfilePersonalDataModel(name: $name, sectionName: $sectionName, site: $site, email: $email, birthdayDate: $birthdayDate, joinDate: $joinDate, address: $address, phone: $phone, gender: $gender, status: $status, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class _$ProfilePersonalDataModelCopyWith<$Res> implements $ProfilePersonalDataModelCopyWith<$Res> {
  factory _$ProfilePersonalDataModelCopyWith(_ProfilePersonalDataModel value, $Res Function(_ProfilePersonalDataModel) _then) = __$ProfilePersonalDataModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? name,@AsString() String? sectionName,@AsString() String? site,@AsString() String? email,@AsString() String? birthdayDate,@AsString() String? joinDate,@AsString() String? address,@AsString() String? phone,@AsString() String? gender,@AsString() String? status,@AsString() String? profileImage
});




}
/// @nodoc
class __$ProfilePersonalDataModelCopyWithImpl<$Res>
    implements _$ProfilePersonalDataModelCopyWith<$Res> {
  __$ProfilePersonalDataModelCopyWithImpl(this._self, this._then);

  final _ProfilePersonalDataModel _self;
  final $Res Function(_ProfilePersonalDataModel) _then;

/// Create a copy of ProfilePersonalDataModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? sectionName = freezed,Object? site = freezed,Object? email = freezed,Object? birthdayDate = freezed,Object? joinDate = freezed,Object? address = freezed,Object? phone = freezed,Object? gender = freezed,Object? status = freezed,Object? profileImage = freezed,}) {
  return _then(_ProfilePersonalDataModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,site: freezed == site ? _self.site : site // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,birthdayDate: freezed == birthdayDate ? _self.birthdayDate : birthdayDate // ignore: cast_nullable_to_non_nullable
as String?,joinDate: freezed == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProfileWalletModel implements DiagnosticableTreeMixin {

@AsString() String? get salary;@AsString() String? get netSalary;@AsString() String? get bonus;@AsString() String? get deduction;
/// Create a copy of ProfileWalletModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileWalletModelCopyWith<ProfileWalletModel> get copyWith => _$ProfileWalletModelCopyWithImpl<ProfileWalletModel>(this as ProfileWalletModel, _$identity);

  /// Serializes this ProfileWalletModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ProfileWalletModel;
  properties
    ..add(DiagnosticsProperty('type', 'ProfileWalletModel'))
    ..add(DiagnosticsProperty('salary', _this.salary))..add(DiagnosticsProperty('netSalary', _this.netSalary))..add(DiagnosticsProperty('bonus', _this.bonus))..add(DiagnosticsProperty('deduction', _this.deduction));
}

@override
bool operator ==(Object other) {
  final _this = this as ProfileWalletModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileWalletModel&&(identical(other.salary, _this.salary) || other.salary == _this.salary)&&(identical(other.netSalary, _this.netSalary) || other.netSalary == _this.netSalary)&&(identical(other.bonus, _this.bonus) || other.bonus == _this.bonus)&&(identical(other.deduction, _this.deduction) || other.deduction == _this.deduction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileWalletModel;
  return Object.hash(runtimeType,_this.salary,_this.netSalary,_this.bonus,_this.deduction);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ProfileWalletModel;
  return 'ProfileWalletModel(salary: ${_this.salary}, netSalary: ${_this.netSalary}, bonus: ${_this.bonus}, deduction: ${_this.deduction})';
}


}

/// @nodoc
abstract mixin class $ProfileWalletModelCopyWith<$Res>  {
  factory $ProfileWalletModelCopyWith(ProfileWalletModel value, $Res Function(ProfileWalletModel) _then) = _$ProfileWalletModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? salary,@AsString() String? netSalary,@AsString() String? bonus,@AsString() String? deduction
});




}
/// @nodoc
class _$ProfileWalletModelCopyWithImpl<$Res>
    implements $ProfileWalletModelCopyWith<$Res> {
  _$ProfileWalletModelCopyWithImpl(this._self, this._then);

  final ProfileWalletModel _self;
  final $Res Function(ProfileWalletModel) _then;

/// Create a copy of ProfileWalletModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? salary = freezed,Object? netSalary = freezed,Object? bonus = freezed,Object? deduction = freezed,}) {
  return _then(ProfileWalletModel(
salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,netSalary: freezed == netSalary ? _self.netSalary : netSalary // ignore: cast_nullable_to_non_nullable
as String?,bonus: freezed == bonus ? _self.bonus : bonus // ignore: cast_nullable_to_non_nullable
as String?,deduction: freezed == deduction ? _self.deduction : deduction // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileWalletModel].
extension ProfileWalletModelPatterns on ProfileWalletModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileWalletModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileWalletModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileWalletModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileWalletModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileWalletModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileWalletModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? salary, @AsString()  String? netSalary, @AsString()  String? bonus, @AsString()  String? deduction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileWalletModel() when $default != null:
return $default(_that.salary,_that.netSalary,_that.bonus,_that.deduction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? salary, @AsString()  String? netSalary, @AsString()  String? bonus, @AsString()  String? deduction)  $default,) {final _that = this;
switch (_that) {
case _ProfileWalletModel():
return $default(_that.salary,_that.netSalary,_that.bonus,_that.deduction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? salary, @AsString()  String? netSalary, @AsString()  String? bonus, @AsString()  String? deduction)?  $default,) {final _that = this;
switch (_that) {
case _ProfileWalletModel() when $default != null:
return $default(_that.salary,_that.netSalary,_that.bonus,_that.deduction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileWalletModel with DiagnosticableTreeMixin implements ProfileWalletModel {
  const _ProfileWalletModel({@AsString() this.salary, @AsString() this.netSalary, @AsString() this.bonus, @AsString() this.deduction});
  factory _ProfileWalletModel.fromJson(Map<String, dynamic> json) => _$ProfileWalletModelFromJson(json);

@override@AsString() final  String? salary;
@override@AsString() final  String? netSalary;
@override@AsString() final  String? bonus;
@override@AsString() final  String? deduction;

/// Create a copy of ProfileWalletModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileWalletModelCopyWith<_ProfileWalletModel> get copyWith => __$ProfileWalletModelCopyWithImpl<_ProfileWalletModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileWalletModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ProfileWalletModel'))
    ..add(DiagnosticsProperty('salary', salary))..add(DiagnosticsProperty('netSalary', netSalary))..add(DiagnosticsProperty('bonus', bonus))..add(DiagnosticsProperty('deduction', deduction));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileWalletModel&&(identical(other.salary, salary) || other.salary == salary)&&(identical(other.netSalary, netSalary) || other.netSalary == netSalary)&&(identical(other.bonus, bonus) || other.bonus == bonus)&&(identical(other.deduction, deduction) || other.deduction == deduction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,salary,netSalary,bonus,deduction);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ProfileWalletModel(salary: $salary, netSalary: $netSalary, bonus: $bonus, deduction: $deduction)';
}


}

/// @nodoc
abstract mixin class _$ProfileWalletModelCopyWith<$Res> implements $ProfileWalletModelCopyWith<$Res> {
  factory _$ProfileWalletModelCopyWith(_ProfileWalletModel value, $Res Function(_ProfileWalletModel) _then) = __$ProfileWalletModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? salary,@AsString() String? netSalary,@AsString() String? bonus,@AsString() String? deduction
});




}
/// @nodoc
class __$ProfileWalletModelCopyWithImpl<$Res>
    implements _$ProfileWalletModelCopyWith<$Res> {
  __$ProfileWalletModelCopyWithImpl(this._self, this._then);

  final _ProfileWalletModel _self;
  final $Res Function(_ProfileWalletModel) _then;

/// Create a copy of ProfileWalletModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? salary = freezed,Object? netSalary = freezed,Object? bonus = freezed,Object? deduction = freezed,}) {
  return _then(_ProfileWalletModel(
salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,netSalary: freezed == netSalary ? _self.netSalary : netSalary // ignore: cast_nullable_to_non_nullable
as String?,bonus: freezed == bonus ? _self.bonus : bonus // ignore: cast_nullable_to_non_nullable
as String?,deduction: freezed == deduction ? _self.deduction : deduction // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProfileAttendanceModel implements DiagnosticableTreeMixin {

@AsString() String? get totalDelay;@AsString() String? get totalAttendTime;
/// Create a copy of ProfileAttendanceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileAttendanceModelCopyWith<ProfileAttendanceModel> get copyWith => _$ProfileAttendanceModelCopyWithImpl<ProfileAttendanceModel>(this as ProfileAttendanceModel, _$identity);

  /// Serializes this ProfileAttendanceModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ProfileAttendanceModel;
  properties
    ..add(DiagnosticsProperty('type', 'ProfileAttendanceModel'))
    ..add(DiagnosticsProperty('totalDelay', _this.totalDelay))..add(DiagnosticsProperty('totalAttendTime', _this.totalAttendTime));
}

@override
bool operator ==(Object other) {
  final _this = this as ProfileAttendanceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileAttendanceModel&&(identical(other.totalDelay, _this.totalDelay) || other.totalDelay == _this.totalDelay)&&(identical(other.totalAttendTime, _this.totalAttendTime) || other.totalAttendTime == _this.totalAttendTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileAttendanceModel;
  return Object.hash(runtimeType,_this.totalDelay,_this.totalAttendTime);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ProfileAttendanceModel;
  return 'ProfileAttendanceModel(totalDelay: ${_this.totalDelay}, totalAttendTime: ${_this.totalAttendTime})';
}


}

/// @nodoc
abstract mixin class $ProfileAttendanceModelCopyWith<$Res>  {
  factory $ProfileAttendanceModelCopyWith(ProfileAttendanceModel value, $Res Function(ProfileAttendanceModel) _then) = _$ProfileAttendanceModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? totalDelay,@AsString() String? totalAttendTime
});




}
/// @nodoc
class _$ProfileAttendanceModelCopyWithImpl<$Res>
    implements $ProfileAttendanceModelCopyWith<$Res> {
  _$ProfileAttendanceModelCopyWithImpl(this._self, this._then);

  final ProfileAttendanceModel _self;
  final $Res Function(ProfileAttendanceModel) _then;

/// Create a copy of ProfileAttendanceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalDelay = freezed,Object? totalAttendTime = freezed,}) {
  return _then(ProfileAttendanceModel(
totalDelay: freezed == totalDelay ? _self.totalDelay : totalDelay // ignore: cast_nullable_to_non_nullable
as String?,totalAttendTime: freezed == totalAttendTime ? _self.totalAttendTime : totalAttendTime // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileAttendanceModel].
extension ProfileAttendanceModelPatterns on ProfileAttendanceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileAttendanceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileAttendanceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileAttendanceModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileAttendanceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileAttendanceModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileAttendanceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? totalDelay, @AsString()  String? totalAttendTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileAttendanceModel() when $default != null:
return $default(_that.totalDelay,_that.totalAttendTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? totalDelay, @AsString()  String? totalAttendTime)  $default,) {final _that = this;
switch (_that) {
case _ProfileAttendanceModel():
return $default(_that.totalDelay,_that.totalAttendTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? totalDelay, @AsString()  String? totalAttendTime)?  $default,) {final _that = this;
switch (_that) {
case _ProfileAttendanceModel() when $default != null:
return $default(_that.totalDelay,_that.totalAttendTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileAttendanceModel with DiagnosticableTreeMixin implements ProfileAttendanceModel {
  const _ProfileAttendanceModel({@AsString() this.totalDelay, @AsString() this.totalAttendTime});
  factory _ProfileAttendanceModel.fromJson(Map<String, dynamic> json) => _$ProfileAttendanceModelFromJson(json);

@override@AsString() final  String? totalDelay;
@override@AsString() final  String? totalAttendTime;

/// Create a copy of ProfileAttendanceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileAttendanceModelCopyWith<_ProfileAttendanceModel> get copyWith => __$ProfileAttendanceModelCopyWithImpl<_ProfileAttendanceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileAttendanceModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ProfileAttendanceModel'))
    ..add(DiagnosticsProperty('totalDelay', totalDelay))..add(DiagnosticsProperty('totalAttendTime', totalAttendTime));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileAttendanceModel&&(identical(other.totalDelay, totalDelay) || other.totalDelay == totalDelay)&&(identical(other.totalAttendTime, totalAttendTime) || other.totalAttendTime == totalAttendTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalDelay,totalAttendTime);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ProfileAttendanceModel(totalDelay: $totalDelay, totalAttendTime: $totalAttendTime)';
}


}

/// @nodoc
abstract mixin class _$ProfileAttendanceModelCopyWith<$Res> implements $ProfileAttendanceModelCopyWith<$Res> {
  factory _$ProfileAttendanceModelCopyWith(_ProfileAttendanceModel value, $Res Function(_ProfileAttendanceModel) _then) = __$ProfileAttendanceModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? totalDelay,@AsString() String? totalAttendTime
});




}
/// @nodoc
class __$ProfileAttendanceModelCopyWithImpl<$Res>
    implements _$ProfileAttendanceModelCopyWith<$Res> {
  __$ProfileAttendanceModelCopyWithImpl(this._self, this._then);

  final _ProfileAttendanceModel _self;
  final $Res Function(_ProfileAttendanceModel) _then;

/// Create a copy of ProfileAttendanceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalDelay = freezed,Object? totalAttendTime = freezed,}) {
  return _then(_ProfileAttendanceModel(
totalDelay: freezed == totalDelay ? _self.totalDelay : totalDelay // ignore: cast_nullable_to_non_nullable
as String?,totalAttendTime: freezed == totalAttendTime ? _self.totalAttendTime : totalAttendTime // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProfileVacationsModel implements DiagnosticableTreeMixin {

@AsString() String? get vacationCount;@AsString() String? get permissionCount;@AsString() String? get pendingCount;
/// Create a copy of ProfileVacationsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileVacationsModelCopyWith<ProfileVacationsModel> get copyWith => _$ProfileVacationsModelCopyWithImpl<ProfileVacationsModel>(this as ProfileVacationsModel, _$identity);

  /// Serializes this ProfileVacationsModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ProfileVacationsModel;
  properties
    ..add(DiagnosticsProperty('type', 'ProfileVacationsModel'))
    ..add(DiagnosticsProperty('vacationCount', _this.vacationCount))..add(DiagnosticsProperty('permissionCount', _this.permissionCount))..add(DiagnosticsProperty('pendingCount', _this.pendingCount));
}

@override
bool operator ==(Object other) {
  final _this = this as ProfileVacationsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileVacationsModel&&(identical(other.vacationCount, _this.vacationCount) || other.vacationCount == _this.vacationCount)&&(identical(other.permissionCount, _this.permissionCount) || other.permissionCount == _this.permissionCount)&&(identical(other.pendingCount, _this.pendingCount) || other.pendingCount == _this.pendingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileVacationsModel;
  return Object.hash(runtimeType,_this.vacationCount,_this.permissionCount,_this.pendingCount);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ProfileVacationsModel;
  return 'ProfileVacationsModel(vacationCount: ${_this.vacationCount}, permissionCount: ${_this.permissionCount}, pendingCount: ${_this.pendingCount})';
}


}

/// @nodoc
abstract mixin class $ProfileVacationsModelCopyWith<$Res>  {
  factory $ProfileVacationsModelCopyWith(ProfileVacationsModel value, $Res Function(ProfileVacationsModel) _then) = _$ProfileVacationsModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? vacationCount,@AsString() String? permissionCount,@AsString() String? pendingCount
});




}
/// @nodoc
class _$ProfileVacationsModelCopyWithImpl<$Res>
    implements $ProfileVacationsModelCopyWith<$Res> {
  _$ProfileVacationsModelCopyWithImpl(this._self, this._then);

  final ProfileVacationsModel _self;
  final $Res Function(ProfileVacationsModel) _then;

/// Create a copy of ProfileVacationsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vacationCount = freezed,Object? permissionCount = freezed,Object? pendingCount = freezed,}) {
  return _then(ProfileVacationsModel(
vacationCount: freezed == vacationCount ? _self.vacationCount : vacationCount // ignore: cast_nullable_to_non_nullable
as String?,permissionCount: freezed == permissionCount ? _self.permissionCount : permissionCount // ignore: cast_nullable_to_non_nullable
as String?,pendingCount: freezed == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileVacationsModel].
extension ProfileVacationsModelPatterns on ProfileVacationsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileVacationsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileVacationsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileVacationsModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileVacationsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileVacationsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileVacationsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? vacationCount, @AsString()  String? permissionCount, @AsString()  String? pendingCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileVacationsModel() when $default != null:
return $default(_that.vacationCount,_that.permissionCount,_that.pendingCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? vacationCount, @AsString()  String? permissionCount, @AsString()  String? pendingCount)  $default,) {final _that = this;
switch (_that) {
case _ProfileVacationsModel():
return $default(_that.vacationCount,_that.permissionCount,_that.pendingCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? vacationCount, @AsString()  String? permissionCount, @AsString()  String? pendingCount)?  $default,) {final _that = this;
switch (_that) {
case _ProfileVacationsModel() when $default != null:
return $default(_that.vacationCount,_that.permissionCount,_that.pendingCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileVacationsModel with DiagnosticableTreeMixin implements ProfileVacationsModel {
  const _ProfileVacationsModel({@AsString() this.vacationCount, @AsString() this.permissionCount, @AsString() this.pendingCount});
  factory _ProfileVacationsModel.fromJson(Map<String, dynamic> json) => _$ProfileVacationsModelFromJson(json);

@override@AsString() final  String? vacationCount;
@override@AsString() final  String? permissionCount;
@override@AsString() final  String? pendingCount;

/// Create a copy of ProfileVacationsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileVacationsModelCopyWith<_ProfileVacationsModel> get copyWith => __$ProfileVacationsModelCopyWithImpl<_ProfileVacationsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileVacationsModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ProfileVacationsModel'))
    ..add(DiagnosticsProperty('vacationCount', vacationCount))..add(DiagnosticsProperty('permissionCount', permissionCount))..add(DiagnosticsProperty('pendingCount', pendingCount));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileVacationsModel&&(identical(other.vacationCount, vacationCount) || other.vacationCount == vacationCount)&&(identical(other.permissionCount, permissionCount) || other.permissionCount == permissionCount)&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,vacationCount,permissionCount,pendingCount);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ProfileVacationsModel(vacationCount: $vacationCount, permissionCount: $permissionCount, pendingCount: $pendingCount)';
}


}

/// @nodoc
abstract mixin class _$ProfileVacationsModelCopyWith<$Res> implements $ProfileVacationsModelCopyWith<$Res> {
  factory _$ProfileVacationsModelCopyWith(_ProfileVacationsModel value, $Res Function(_ProfileVacationsModel) _then) = __$ProfileVacationsModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? vacationCount,@AsString() String? permissionCount,@AsString() String? pendingCount
});




}
/// @nodoc
class __$ProfileVacationsModelCopyWithImpl<$Res>
    implements _$ProfileVacationsModelCopyWith<$Res> {
  __$ProfileVacationsModelCopyWithImpl(this._self, this._then);

  final _ProfileVacationsModel _self;
  final $Res Function(_ProfileVacationsModel) _then;

/// Create a copy of ProfileVacationsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vacationCount = freezed,Object? permissionCount = freezed,Object? pendingCount = freezed,}) {
  return _then(_ProfileVacationsModel(
vacationCount: freezed == vacationCount ? _self.vacationCount : vacationCount // ignore: cast_nullable_to_non_nullable
as String?,permissionCount: freezed == permissionCount ? _self.permissionCount : permissionCount // ignore: cast_nullable_to_non_nullable
as String?,pendingCount: freezed == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProfileErrorsModel implements DiagnosticableTreeMixin {

@AsString() String? get errorCount;
/// Create a copy of ProfileErrorsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileErrorsModelCopyWith<ProfileErrorsModel> get copyWith => _$ProfileErrorsModelCopyWithImpl<ProfileErrorsModel>(this as ProfileErrorsModel, _$identity);

  /// Serializes this ProfileErrorsModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ProfileErrorsModel;
  properties
    ..add(DiagnosticsProperty('type', 'ProfileErrorsModel'))
    ..add(DiagnosticsProperty('errorCount', _this.errorCount));
}

@override
bool operator ==(Object other) {
  final _this = this as ProfileErrorsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileErrorsModel&&(identical(other.errorCount, _this.errorCount) || other.errorCount == _this.errorCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileErrorsModel;
  return Object.hash(runtimeType,_this.errorCount);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ProfileErrorsModel;
  return 'ProfileErrorsModel(errorCount: ${_this.errorCount})';
}


}

/// @nodoc
abstract mixin class $ProfileErrorsModelCopyWith<$Res>  {
  factory $ProfileErrorsModelCopyWith(ProfileErrorsModel value, $Res Function(ProfileErrorsModel) _then) = _$ProfileErrorsModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? errorCount
});




}
/// @nodoc
class _$ProfileErrorsModelCopyWithImpl<$Res>
    implements $ProfileErrorsModelCopyWith<$Res> {
  _$ProfileErrorsModelCopyWithImpl(this._self, this._then);

  final ProfileErrorsModel _self;
  final $Res Function(ProfileErrorsModel) _then;

/// Create a copy of ProfileErrorsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? errorCount = freezed,}) {
  return _then(ProfileErrorsModel(
errorCount: freezed == errorCount ? _self.errorCount : errorCount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileErrorsModel].
extension ProfileErrorsModelPatterns on ProfileErrorsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileErrorsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileErrorsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileErrorsModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileErrorsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileErrorsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileErrorsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? errorCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileErrorsModel() when $default != null:
return $default(_that.errorCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? errorCount)  $default,) {final _that = this;
switch (_that) {
case _ProfileErrorsModel():
return $default(_that.errorCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? errorCount)?  $default,) {final _that = this;
switch (_that) {
case _ProfileErrorsModel() when $default != null:
return $default(_that.errorCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileErrorsModel with DiagnosticableTreeMixin implements ProfileErrorsModel {
  const _ProfileErrorsModel({@AsString() this.errorCount});
  factory _ProfileErrorsModel.fromJson(Map<String, dynamic> json) => _$ProfileErrorsModelFromJson(json);

@override@AsString() final  String? errorCount;

/// Create a copy of ProfileErrorsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileErrorsModelCopyWith<_ProfileErrorsModel> get copyWith => __$ProfileErrorsModelCopyWithImpl<_ProfileErrorsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileErrorsModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ProfileErrorsModel'))
    ..add(DiagnosticsProperty('errorCount', errorCount));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileErrorsModel&&(identical(other.errorCount, errorCount) || other.errorCount == errorCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,errorCount);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ProfileErrorsModel(errorCount: $errorCount)';
}


}

/// @nodoc
abstract mixin class _$ProfileErrorsModelCopyWith<$Res> implements $ProfileErrorsModelCopyWith<$Res> {
  factory _$ProfileErrorsModelCopyWith(_ProfileErrorsModel value, $Res Function(_ProfileErrorsModel) _then) = __$ProfileErrorsModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? errorCount
});




}
/// @nodoc
class __$ProfileErrorsModelCopyWithImpl<$Res>
    implements _$ProfileErrorsModelCopyWith<$Res> {
  __$ProfileErrorsModelCopyWithImpl(this._self, this._then);

  final _ProfileErrorsModel _self;
  final $Res Function(_ProfileErrorsModel) _then;

/// Create a copy of ProfileErrorsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? errorCount = freezed,}) {
  return _then(_ProfileErrorsModel(
errorCount: freezed == errorCount ? _self.errorCount : errorCount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProfilePercentageModel implements DiagnosticableTreeMixin {

@AsString() String? get finalPercentage;@AsString() String? get finalGrade;@AsString() String? get mangerEvaluation;@AsString() String? get errors;@AsString() String? get attend;@AsString() String? get productivity;
/// Create a copy of ProfilePercentageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfilePercentageModelCopyWith<ProfilePercentageModel> get copyWith => _$ProfilePercentageModelCopyWithImpl<ProfilePercentageModel>(this as ProfilePercentageModel, _$identity);

  /// Serializes this ProfilePercentageModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ProfilePercentageModel;
  properties
    ..add(DiagnosticsProperty('type', 'ProfilePercentageModel'))
    ..add(DiagnosticsProperty('finalPercentage', _this.finalPercentage))..add(DiagnosticsProperty('finalGrade', _this.finalGrade))..add(DiagnosticsProperty('mangerEvaluation', _this.mangerEvaluation))..add(DiagnosticsProperty('errors', _this.errors))..add(DiagnosticsProperty('attend', _this.attend))..add(DiagnosticsProperty('productivity', _this.productivity));
}

@override
bool operator ==(Object other) {
  final _this = this as ProfilePercentageModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfilePercentageModel&&(identical(other.finalPercentage, _this.finalPercentage) || other.finalPercentage == _this.finalPercentage)&&(identical(other.finalGrade, _this.finalGrade) || other.finalGrade == _this.finalGrade)&&(identical(other.mangerEvaluation, _this.mangerEvaluation) || other.mangerEvaluation == _this.mangerEvaluation)&&(identical(other.errors, _this.errors) || other.errors == _this.errors)&&(identical(other.attend, _this.attend) || other.attend == _this.attend)&&(identical(other.productivity, _this.productivity) || other.productivity == _this.productivity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfilePercentageModel;
  return Object.hash(runtimeType,_this.finalPercentage,_this.finalGrade,_this.mangerEvaluation,_this.errors,_this.attend,_this.productivity);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ProfilePercentageModel;
  return 'ProfilePercentageModel(finalPercentage: ${_this.finalPercentage}, finalGrade: ${_this.finalGrade}, mangerEvaluation: ${_this.mangerEvaluation}, errors: ${_this.errors}, attend: ${_this.attend}, productivity: ${_this.productivity})';
}


}

/// @nodoc
abstract mixin class $ProfilePercentageModelCopyWith<$Res>  {
  factory $ProfilePercentageModelCopyWith(ProfilePercentageModel value, $Res Function(ProfilePercentageModel) _then) = _$ProfilePercentageModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? finalPercentage,@AsString() String? finalGrade,@AsString() String? mangerEvaluation,@AsString() String? errors,@AsString() String? attend,@AsString() String? productivity
});




}
/// @nodoc
class _$ProfilePercentageModelCopyWithImpl<$Res>
    implements $ProfilePercentageModelCopyWith<$Res> {
  _$ProfilePercentageModelCopyWithImpl(this._self, this._then);

  final ProfilePercentageModel _self;
  final $Res Function(ProfilePercentageModel) _then;

/// Create a copy of ProfilePercentageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? finalPercentage = freezed,Object? finalGrade = freezed,Object? mangerEvaluation = freezed,Object? errors = freezed,Object? attend = freezed,Object? productivity = freezed,}) {
  return _then(ProfilePercentageModel(
finalPercentage: freezed == finalPercentage ? _self.finalPercentage : finalPercentage // ignore: cast_nullable_to_non_nullable
as String?,finalGrade: freezed == finalGrade ? _self.finalGrade : finalGrade // ignore: cast_nullable_to_non_nullable
as String?,mangerEvaluation: freezed == mangerEvaluation ? _self.mangerEvaluation : mangerEvaluation // ignore: cast_nullable_to_non_nullable
as String?,errors: freezed == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as String?,attend: freezed == attend ? _self.attend : attend // ignore: cast_nullable_to_non_nullable
as String?,productivity: freezed == productivity ? _self.productivity : productivity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfilePercentageModel].
extension ProfilePercentageModelPatterns on ProfilePercentageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfilePercentageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfilePercentageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfilePercentageModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfilePercentageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfilePercentageModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfilePercentageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? finalPercentage, @AsString()  String? finalGrade, @AsString()  String? mangerEvaluation, @AsString()  String? errors, @AsString()  String? attend, @AsString()  String? productivity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfilePercentageModel() when $default != null:
return $default(_that.finalPercentage,_that.finalGrade,_that.mangerEvaluation,_that.errors,_that.attend,_that.productivity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? finalPercentage, @AsString()  String? finalGrade, @AsString()  String? mangerEvaluation, @AsString()  String? errors, @AsString()  String? attend, @AsString()  String? productivity)  $default,) {final _that = this;
switch (_that) {
case _ProfilePercentageModel():
return $default(_that.finalPercentage,_that.finalGrade,_that.mangerEvaluation,_that.errors,_that.attend,_that.productivity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? finalPercentage, @AsString()  String? finalGrade, @AsString()  String? mangerEvaluation, @AsString()  String? errors, @AsString()  String? attend, @AsString()  String? productivity)?  $default,) {final _that = this;
switch (_that) {
case _ProfilePercentageModel() when $default != null:
return $default(_that.finalPercentage,_that.finalGrade,_that.mangerEvaluation,_that.errors,_that.attend,_that.productivity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfilePercentageModel with DiagnosticableTreeMixin implements ProfilePercentageModel {
  const _ProfilePercentageModel({@AsString() this.finalPercentage, @AsString() this.finalGrade, @AsString() this.mangerEvaluation, @AsString() this.errors, @AsString() this.attend, @AsString() this.productivity});
  factory _ProfilePercentageModel.fromJson(Map<String, dynamic> json) => _$ProfilePercentageModelFromJson(json);

@override@AsString() final  String? finalPercentage;
@override@AsString() final  String? finalGrade;
@override@AsString() final  String? mangerEvaluation;
@override@AsString() final  String? errors;
@override@AsString() final  String? attend;
@override@AsString() final  String? productivity;

/// Create a copy of ProfilePercentageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfilePercentageModelCopyWith<_ProfilePercentageModel> get copyWith => __$ProfilePercentageModelCopyWithImpl<_ProfilePercentageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfilePercentageModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ProfilePercentageModel'))
    ..add(DiagnosticsProperty('finalPercentage', finalPercentage))..add(DiagnosticsProperty('finalGrade', finalGrade))..add(DiagnosticsProperty('mangerEvaluation', mangerEvaluation))..add(DiagnosticsProperty('errors', errors))..add(DiagnosticsProperty('attend', attend))..add(DiagnosticsProperty('productivity', productivity));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfilePercentageModel&&(identical(other.finalPercentage, finalPercentage) || other.finalPercentage == finalPercentage)&&(identical(other.finalGrade, finalGrade) || other.finalGrade == finalGrade)&&(identical(other.mangerEvaluation, mangerEvaluation) || other.mangerEvaluation == mangerEvaluation)&&(identical(other.errors, errors) || other.errors == errors)&&(identical(other.attend, attend) || other.attend == attend)&&(identical(other.productivity, productivity) || other.productivity == productivity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,finalPercentage,finalGrade,mangerEvaluation,errors,attend,productivity);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ProfilePercentageModel(finalPercentage: $finalPercentage, finalGrade: $finalGrade, mangerEvaluation: $mangerEvaluation, errors: $errors, attend: $attend, productivity: $productivity)';
}


}

/// @nodoc
abstract mixin class _$ProfilePercentageModelCopyWith<$Res> implements $ProfilePercentageModelCopyWith<$Res> {
  factory _$ProfilePercentageModelCopyWith(_ProfilePercentageModel value, $Res Function(_ProfilePercentageModel) _then) = __$ProfilePercentageModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? finalPercentage,@AsString() String? finalGrade,@AsString() String? mangerEvaluation,@AsString() String? errors,@AsString() String? attend,@AsString() String? productivity
});




}
/// @nodoc
class __$ProfilePercentageModelCopyWithImpl<$Res>
    implements _$ProfilePercentageModelCopyWith<$Res> {
  __$ProfilePercentageModelCopyWithImpl(this._self, this._then);

  final _ProfilePercentageModel _self;
  final $Res Function(_ProfilePercentageModel) _then;

/// Create a copy of ProfilePercentageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? finalPercentage = freezed,Object? finalGrade = freezed,Object? mangerEvaluation = freezed,Object? errors = freezed,Object? attend = freezed,Object? productivity = freezed,}) {
  return _then(_ProfilePercentageModel(
finalPercentage: freezed == finalPercentage ? _self.finalPercentage : finalPercentage // ignore: cast_nullable_to_non_nullable
as String?,finalGrade: freezed == finalGrade ? _self.finalGrade : finalGrade // ignore: cast_nullable_to_non_nullable
as String?,mangerEvaluation: freezed == mangerEvaluation ? _self.mangerEvaluation : mangerEvaluation // ignore: cast_nullable_to_non_nullable
as String?,errors: freezed == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as String?,attend: freezed == attend ? _self.attend : attend // ignore: cast_nullable_to_non_nullable
as String?,productivity: freezed == productivity ? _self.productivity : productivity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProfileTeamPerformanceModel implements DiagnosticableTreeMixin {

@AsString() String? get myPoints;@AsString() String? get mySectionRank;@AsString() String? get sectionTotalRanked;
/// Create a copy of ProfileTeamPerformanceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileTeamPerformanceModelCopyWith<ProfileTeamPerformanceModel> get copyWith => _$ProfileTeamPerformanceModelCopyWithImpl<ProfileTeamPerformanceModel>(this as ProfileTeamPerformanceModel, _$identity);

  /// Serializes this ProfileTeamPerformanceModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ProfileTeamPerformanceModel;
  properties
    ..add(DiagnosticsProperty('type', 'ProfileTeamPerformanceModel'))
    ..add(DiagnosticsProperty('myPoints', _this.myPoints))..add(DiagnosticsProperty('mySectionRank', _this.mySectionRank))..add(DiagnosticsProperty('sectionTotalRanked', _this.sectionTotalRanked));
}

@override
bool operator ==(Object other) {
  final _this = this as ProfileTeamPerformanceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileTeamPerformanceModel&&(identical(other.myPoints, _this.myPoints) || other.myPoints == _this.myPoints)&&(identical(other.mySectionRank, _this.mySectionRank) || other.mySectionRank == _this.mySectionRank)&&(identical(other.sectionTotalRanked, _this.sectionTotalRanked) || other.sectionTotalRanked == _this.sectionTotalRanked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileTeamPerformanceModel;
  return Object.hash(runtimeType,_this.myPoints,_this.mySectionRank,_this.sectionTotalRanked);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ProfileTeamPerformanceModel;
  return 'ProfileTeamPerformanceModel(myPoints: ${_this.myPoints}, mySectionRank: ${_this.mySectionRank}, sectionTotalRanked: ${_this.sectionTotalRanked})';
}


}

/// @nodoc
abstract mixin class $ProfileTeamPerformanceModelCopyWith<$Res>  {
  factory $ProfileTeamPerformanceModelCopyWith(ProfileTeamPerformanceModel value, $Res Function(ProfileTeamPerformanceModel) _then) = _$ProfileTeamPerformanceModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? myPoints,@AsString() String? mySectionRank,@AsString() String? sectionTotalRanked
});




}
/// @nodoc
class _$ProfileTeamPerformanceModelCopyWithImpl<$Res>
    implements $ProfileTeamPerformanceModelCopyWith<$Res> {
  _$ProfileTeamPerformanceModelCopyWithImpl(this._self, this._then);

  final ProfileTeamPerformanceModel _self;
  final $Res Function(ProfileTeamPerformanceModel) _then;

/// Create a copy of ProfileTeamPerformanceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? myPoints = freezed,Object? mySectionRank = freezed,Object? sectionTotalRanked = freezed,}) {
  return _then(ProfileTeamPerformanceModel(
myPoints: freezed == myPoints ? _self.myPoints : myPoints // ignore: cast_nullable_to_non_nullable
as String?,mySectionRank: freezed == mySectionRank ? _self.mySectionRank : mySectionRank // ignore: cast_nullable_to_non_nullable
as String?,sectionTotalRanked: freezed == sectionTotalRanked ? _self.sectionTotalRanked : sectionTotalRanked // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileTeamPerformanceModel].
extension ProfileTeamPerformanceModelPatterns on ProfileTeamPerformanceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileTeamPerformanceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileTeamPerformanceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileTeamPerformanceModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileTeamPerformanceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileTeamPerformanceModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileTeamPerformanceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? myPoints, @AsString()  String? mySectionRank, @AsString()  String? sectionTotalRanked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileTeamPerformanceModel() when $default != null:
return $default(_that.myPoints,_that.mySectionRank,_that.sectionTotalRanked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? myPoints, @AsString()  String? mySectionRank, @AsString()  String? sectionTotalRanked)  $default,) {final _that = this;
switch (_that) {
case _ProfileTeamPerformanceModel():
return $default(_that.myPoints,_that.mySectionRank,_that.sectionTotalRanked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? myPoints, @AsString()  String? mySectionRank, @AsString()  String? sectionTotalRanked)?  $default,) {final _that = this;
switch (_that) {
case _ProfileTeamPerformanceModel() when $default != null:
return $default(_that.myPoints,_that.mySectionRank,_that.sectionTotalRanked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileTeamPerformanceModel with DiagnosticableTreeMixin implements ProfileTeamPerformanceModel {
  const _ProfileTeamPerformanceModel({@AsString() this.myPoints, @AsString() this.mySectionRank, @AsString() this.sectionTotalRanked});
  factory _ProfileTeamPerformanceModel.fromJson(Map<String, dynamic> json) => _$ProfileTeamPerformanceModelFromJson(json);

@override@AsString() final  String? myPoints;
@override@AsString() final  String? mySectionRank;
@override@AsString() final  String? sectionTotalRanked;

/// Create a copy of ProfileTeamPerformanceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileTeamPerformanceModelCopyWith<_ProfileTeamPerformanceModel> get copyWith => __$ProfileTeamPerformanceModelCopyWithImpl<_ProfileTeamPerformanceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileTeamPerformanceModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ProfileTeamPerformanceModel'))
    ..add(DiagnosticsProperty('myPoints', myPoints))..add(DiagnosticsProperty('mySectionRank', mySectionRank))..add(DiagnosticsProperty('sectionTotalRanked', sectionTotalRanked));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileTeamPerformanceModel&&(identical(other.myPoints, myPoints) || other.myPoints == myPoints)&&(identical(other.mySectionRank, mySectionRank) || other.mySectionRank == mySectionRank)&&(identical(other.sectionTotalRanked, sectionTotalRanked) || other.sectionTotalRanked == sectionTotalRanked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,myPoints,mySectionRank,sectionTotalRanked);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ProfileTeamPerformanceModel(myPoints: $myPoints, mySectionRank: $mySectionRank, sectionTotalRanked: $sectionTotalRanked)';
}


}

/// @nodoc
abstract mixin class _$ProfileTeamPerformanceModelCopyWith<$Res> implements $ProfileTeamPerformanceModelCopyWith<$Res> {
  factory _$ProfileTeamPerformanceModelCopyWith(_ProfileTeamPerformanceModel value, $Res Function(_ProfileTeamPerformanceModel) _then) = __$ProfileTeamPerformanceModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? myPoints,@AsString() String? mySectionRank,@AsString() String? sectionTotalRanked
});




}
/// @nodoc
class __$ProfileTeamPerformanceModelCopyWithImpl<$Res>
    implements _$ProfileTeamPerformanceModelCopyWith<$Res> {
  __$ProfileTeamPerformanceModelCopyWithImpl(this._self, this._then);

  final _ProfileTeamPerformanceModel _self;
  final $Res Function(_ProfileTeamPerformanceModel) _then;

/// Create a copy of ProfileTeamPerformanceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? myPoints = freezed,Object? mySectionRank = freezed,Object? sectionTotalRanked = freezed,}) {
  return _then(_ProfileTeamPerformanceModel(
myPoints: freezed == myPoints ? _self.myPoints : myPoints // ignore: cast_nullable_to_non_nullable
as String?,mySectionRank: freezed == mySectionRank ? _self.mySectionRank : mySectionRank // ignore: cast_nullable_to_non_nullable
as String?,sectionTotalRanked: freezed == sectionTotalRanked ? _self.sectionTotalRanked : sectionTotalRanked // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
