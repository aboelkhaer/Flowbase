// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'personal_information_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PersonalInformationModelResponse implements DiagnosticableTreeMixin {

 PersonalDetailsModel? get personalData; EducationModel? get education;
/// Create a copy of PersonalInformationModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalInformationModelResponseCopyWith<PersonalInformationModelResponse> get copyWith => _$PersonalInformationModelResponseCopyWithImpl<PersonalInformationModelResponse>(this as PersonalInformationModelResponse, _$identity);

  /// Serializes this PersonalInformationModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as PersonalInformationModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'PersonalInformationModelResponse'))
    ..add(DiagnosticsProperty('personalData', _this.personalData))..add(DiagnosticsProperty('education', _this.education));
}

@override
bool operator ==(Object other) {
  final _this = this as PersonalInformationModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalInformationModelResponse&&(identical(other.personalData, _this.personalData) || other.personalData == _this.personalData)&&(identical(other.education, _this.education) || other.education == _this.education));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PersonalInformationModelResponse;
  return Object.hash(runtimeType,_this.personalData,_this.education);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as PersonalInformationModelResponse;
  return 'PersonalInformationModelResponse(personalData: ${_this.personalData}, education: ${_this.education})';
}


}

/// @nodoc
abstract mixin class $PersonalInformationModelResponseCopyWith<$Res>  {
  factory $PersonalInformationModelResponseCopyWith(PersonalInformationModelResponse value, $Res Function(PersonalInformationModelResponse) _then) = _$PersonalInformationModelResponseCopyWithImpl;
@useResult
$Res call({
 PersonalDetailsModel? personalData, EducationModel? education
});


$PersonalDetailsModelCopyWith<$Res>? get personalData;$EducationModelCopyWith<$Res>? get education;

}
/// @nodoc
class _$PersonalInformationModelResponseCopyWithImpl<$Res>
    implements $PersonalInformationModelResponseCopyWith<$Res> {
  _$PersonalInformationModelResponseCopyWithImpl(this._self, this._then);

  final PersonalInformationModelResponse _self;
  final $Res Function(PersonalInformationModelResponse) _then;

/// Create a copy of PersonalInformationModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? personalData = freezed,Object? education = freezed,}) {
  return _then(PersonalInformationModelResponse(
personalData: freezed == personalData ? _self.personalData : personalData // ignore: cast_nullable_to_non_nullable
as PersonalDetailsModel?,education: freezed == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as EducationModel?,
  ));
}
/// Create a copy of PersonalInformationModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalDetailsModelCopyWith<$Res>? get personalData {
    if (_self.personalData == null) {
    return null;
  }

  return $PersonalDetailsModelCopyWith<$Res>(_self.personalData!, (value) {
    return _then(_self.copyWith(personalData: value));
  });
}/// Create a copy of PersonalInformationModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EducationModelCopyWith<$Res>? get education {
    if (_self.education == null) {
    return null;
  }

  return $EducationModelCopyWith<$Res>(_self.education!, (value) {
    return _then(_self.copyWith(education: value));
  });
}
}


/// Adds pattern-matching-related methods to [PersonalInformationModelResponse].
extension PersonalInformationModelResponsePatterns on PersonalInformationModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonalInformationModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonalInformationModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonalInformationModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _PersonalInformationModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonalInformationModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PersonalInformationModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PersonalDetailsModel? personalData,  EducationModel? education)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonalInformationModelResponse() when $default != null:
return $default(_that.personalData,_that.education);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PersonalDetailsModel? personalData,  EducationModel? education)  $default,) {final _that = this;
switch (_that) {
case _PersonalInformationModelResponse():
return $default(_that.personalData,_that.education);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PersonalDetailsModel? personalData,  EducationModel? education)?  $default,) {final _that = this;
switch (_that) {
case _PersonalInformationModelResponse() when $default != null:
return $default(_that.personalData,_that.education);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PersonalInformationModelResponse with DiagnosticableTreeMixin implements PersonalInformationModelResponse {
  const _PersonalInformationModelResponse({this.personalData, this.education});
  factory _PersonalInformationModelResponse.fromJson(Map<String, dynamic> json) => _$PersonalInformationModelResponseFromJson(json);

@override final  PersonalDetailsModel? personalData;
@override final  EducationModel? education;

/// Create a copy of PersonalInformationModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonalInformationModelResponseCopyWith<_PersonalInformationModelResponse> get copyWith => __$PersonalInformationModelResponseCopyWithImpl<_PersonalInformationModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalInformationModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PersonalInformationModelResponse'))
    ..add(DiagnosticsProperty('personalData', personalData))..add(DiagnosticsProperty('education', education));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonalInformationModelResponse&&(identical(other.personalData, personalData) || other.personalData == personalData)&&(identical(other.education, education) || other.education == education));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,personalData,education);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PersonalInformationModelResponse(personalData: $personalData, education: $education)';
}


}

/// @nodoc
abstract mixin class _$PersonalInformationModelResponseCopyWith<$Res> implements $PersonalInformationModelResponseCopyWith<$Res> {
  factory _$PersonalInformationModelResponseCopyWith(_PersonalInformationModelResponse value, $Res Function(_PersonalInformationModelResponse) _then) = __$PersonalInformationModelResponseCopyWithImpl;
@override @useResult
$Res call({
 PersonalDetailsModel? personalData, EducationModel? education
});


@override $PersonalDetailsModelCopyWith<$Res>? get personalData;@override $EducationModelCopyWith<$Res>? get education;

}
/// @nodoc
class __$PersonalInformationModelResponseCopyWithImpl<$Res>
    implements _$PersonalInformationModelResponseCopyWith<$Res> {
  __$PersonalInformationModelResponseCopyWithImpl(this._self, this._then);

  final _PersonalInformationModelResponse _self;
  final $Res Function(_PersonalInformationModelResponse) _then;

/// Create a copy of PersonalInformationModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? personalData = freezed,Object? education = freezed,}) {
  return _then(_PersonalInformationModelResponse(
personalData: freezed == personalData ? _self.personalData : personalData // ignore: cast_nullable_to_non_nullable
as PersonalDetailsModel?,education: freezed == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as EducationModel?,
  ));
}

/// Create a copy of PersonalInformationModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalDetailsModelCopyWith<$Res>? get personalData {
    if (_self.personalData == null) {
    return null;
  }

  return $PersonalDetailsModelCopyWith<$Res>(_self.personalData!, (value) {
    return _then(_self.copyWith(personalData: value));
  });
}/// Create a copy of PersonalInformationModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EducationModelCopyWith<$Res>? get education {
    if (_self.education == null) {
    return null;
  }

  return $EducationModelCopyWith<$Res>(_self.education!, (value) {
    return _then(_self.copyWith(education: value));
  });
}
}


/// @nodoc
mixin _$PersonalDetailsModel implements DiagnosticableTreeMixin {

@AsString() String? get name;@AsString() String? get sectionName;@AsString() String? get email;@AsString() String? get birthday;@AsString() String? get joinDate;@AsString() String? get frontIdImage;@AsString() String? get backIdImage;@AsString() String? get profileImage;@AsString() String? get address;@AsString() String? get phone;/// `male`, `female` or `other`.
@AsString() String? get gender;/// Marital status: `single` or `married`.
@AsString() String? get status;
/// Create a copy of PersonalDetailsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalDetailsModelCopyWith<PersonalDetailsModel> get copyWith => _$PersonalDetailsModelCopyWithImpl<PersonalDetailsModel>(this as PersonalDetailsModel, _$identity);

  /// Serializes this PersonalDetailsModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as PersonalDetailsModel;
  properties
    ..add(DiagnosticsProperty('type', 'PersonalDetailsModel'))
    ..add(DiagnosticsProperty('name', _this.name))..add(DiagnosticsProperty('sectionName', _this.sectionName))..add(DiagnosticsProperty('email', _this.email))..add(DiagnosticsProperty('birthday', _this.birthday))..add(DiagnosticsProperty('joinDate', _this.joinDate))..add(DiagnosticsProperty('frontIdImage', _this.frontIdImage))..add(DiagnosticsProperty('backIdImage', _this.backIdImage))..add(DiagnosticsProperty('profileImage', _this.profileImage))..add(DiagnosticsProperty('address', _this.address))..add(DiagnosticsProperty('phone', _this.phone))..add(DiagnosticsProperty('gender', _this.gender))..add(DiagnosticsProperty('status', _this.status));
}

@override
bool operator ==(Object other) {
  final _this = this as PersonalDetailsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalDetailsModel&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sectionName, _this.sectionName) || other.sectionName == _this.sectionName)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.birthday, _this.birthday) || other.birthday == _this.birthday)&&(identical(other.joinDate, _this.joinDate) || other.joinDate == _this.joinDate)&&(identical(other.frontIdImage, _this.frontIdImage) || other.frontIdImage == _this.frontIdImage)&&(identical(other.backIdImage, _this.backIdImage) || other.backIdImage == _this.backIdImage)&&(identical(other.profileImage, _this.profileImage) || other.profileImage == _this.profileImage)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PersonalDetailsModel;
  return Object.hash(runtimeType,_this.name,_this.sectionName,_this.email,_this.birthday,_this.joinDate,_this.frontIdImage,_this.backIdImage,_this.profileImage,_this.address,_this.phone,_this.gender,_this.status);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as PersonalDetailsModel;
  return 'PersonalDetailsModel(name: ${_this.name}, sectionName: ${_this.sectionName}, email: ${_this.email}, birthday: ${_this.birthday}, joinDate: ${_this.joinDate}, frontIdImage: ${_this.frontIdImage}, backIdImage: ${_this.backIdImage}, profileImage: ${_this.profileImage}, address: ${_this.address}, phone: ${_this.phone}, gender: ${_this.gender}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $PersonalDetailsModelCopyWith<$Res>  {
  factory $PersonalDetailsModelCopyWith(PersonalDetailsModel value, $Res Function(PersonalDetailsModel) _then) = _$PersonalDetailsModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? name,@AsString() String? sectionName,@AsString() String? email,@AsString() String? birthday,@AsString() String? joinDate,@AsString() String? frontIdImage,@AsString() String? backIdImage,@AsString() String? profileImage,@AsString() String? address,@AsString() String? phone,@AsString() String? gender,@AsString() String? status
});




}
/// @nodoc
class _$PersonalDetailsModelCopyWithImpl<$Res>
    implements $PersonalDetailsModelCopyWith<$Res> {
  _$PersonalDetailsModelCopyWithImpl(this._self, this._then);

  final PersonalDetailsModel _self;
  final $Res Function(PersonalDetailsModel) _then;

/// Create a copy of PersonalDetailsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? sectionName = freezed,Object? email = freezed,Object? birthday = freezed,Object? joinDate = freezed,Object? frontIdImage = freezed,Object? backIdImage = freezed,Object? profileImage = freezed,Object? address = freezed,Object? phone = freezed,Object? gender = freezed,Object? status = freezed,}) {
  return _then(PersonalDetailsModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String?,joinDate: freezed == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as String?,frontIdImage: freezed == frontIdImage ? _self.frontIdImage : frontIdImage // ignore: cast_nullable_to_non_nullable
as String?,backIdImage: freezed == backIdImage ? _self.backIdImage : backIdImage // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalDetailsModel].
extension PersonalDetailsModelPatterns on PersonalDetailsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonalDetailsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonalDetailsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonalDetailsModel value)  $default,){
final _that = this;
switch (_that) {
case _PersonalDetailsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonalDetailsModel value)?  $default,){
final _that = this;
switch (_that) {
case _PersonalDetailsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? name, @AsString()  String? sectionName, @AsString()  String? email, @AsString()  String? birthday, @AsString()  String? joinDate, @AsString()  String? frontIdImage, @AsString()  String? backIdImage, @AsString()  String? profileImage, @AsString()  String? address, @AsString()  String? phone, @AsString()  String? gender, @AsString()  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonalDetailsModel() when $default != null:
return $default(_that.name,_that.sectionName,_that.email,_that.birthday,_that.joinDate,_that.frontIdImage,_that.backIdImage,_that.profileImage,_that.address,_that.phone,_that.gender,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? name, @AsString()  String? sectionName, @AsString()  String? email, @AsString()  String? birthday, @AsString()  String? joinDate, @AsString()  String? frontIdImage, @AsString()  String? backIdImage, @AsString()  String? profileImage, @AsString()  String? address, @AsString()  String? phone, @AsString()  String? gender, @AsString()  String? status)  $default,) {final _that = this;
switch (_that) {
case _PersonalDetailsModel():
return $default(_that.name,_that.sectionName,_that.email,_that.birthday,_that.joinDate,_that.frontIdImage,_that.backIdImage,_that.profileImage,_that.address,_that.phone,_that.gender,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? name, @AsString()  String? sectionName, @AsString()  String? email, @AsString()  String? birthday, @AsString()  String? joinDate, @AsString()  String? frontIdImage, @AsString()  String? backIdImage, @AsString()  String? profileImage, @AsString()  String? address, @AsString()  String? phone, @AsString()  String? gender, @AsString()  String? status)?  $default,) {final _that = this;
switch (_that) {
case _PersonalDetailsModel() when $default != null:
return $default(_that.name,_that.sectionName,_that.email,_that.birthday,_that.joinDate,_that.frontIdImage,_that.backIdImage,_that.profileImage,_that.address,_that.phone,_that.gender,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PersonalDetailsModel with DiagnosticableTreeMixin implements PersonalDetailsModel {
  const _PersonalDetailsModel({@AsString() this.name, @AsString() this.sectionName, @AsString() this.email, @AsString() this.birthday, @AsString() this.joinDate, @AsString() this.frontIdImage, @AsString() this.backIdImage, @AsString() this.profileImage, @AsString() this.address, @AsString() this.phone, @AsString() this.gender, @AsString() this.status});
  factory _PersonalDetailsModel.fromJson(Map<String, dynamic> json) => _$PersonalDetailsModelFromJson(json);

@override@AsString() final  String? name;
@override@AsString() final  String? sectionName;
@override@AsString() final  String? email;
@override@AsString() final  String? birthday;
@override@AsString() final  String? joinDate;
@override@AsString() final  String? frontIdImage;
@override@AsString() final  String? backIdImage;
@override@AsString() final  String? profileImage;
@override@AsString() final  String? address;
@override@AsString() final  String? phone;
/// `male`, `female` or `other`.
@override@AsString() final  String? gender;
/// Marital status: `single` or `married`.
@override@AsString() final  String? status;

/// Create a copy of PersonalDetailsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonalDetailsModelCopyWith<_PersonalDetailsModel> get copyWith => __$PersonalDetailsModelCopyWithImpl<_PersonalDetailsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalDetailsModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PersonalDetailsModel'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('sectionName', sectionName))..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('birthday', birthday))..add(DiagnosticsProperty('joinDate', joinDate))..add(DiagnosticsProperty('frontIdImage', frontIdImage))..add(DiagnosticsProperty('backIdImage', backIdImage))..add(DiagnosticsProperty('profileImage', profileImage))..add(DiagnosticsProperty('address', address))..add(DiagnosticsProperty('phone', phone))..add(DiagnosticsProperty('gender', gender))..add(DiagnosticsProperty('status', status));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonalDetailsModel&&(identical(other.name, name) || other.name == name)&&(identical(other.sectionName, sectionName) || other.sectionName == sectionName)&&(identical(other.email, email) || other.email == email)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.joinDate, joinDate) || other.joinDate == joinDate)&&(identical(other.frontIdImage, frontIdImage) || other.frontIdImage == frontIdImage)&&(identical(other.backIdImage, backIdImage) || other.backIdImage == backIdImage)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,sectionName,email,birthday,joinDate,frontIdImage,backIdImage,profileImage,address,phone,gender,status);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PersonalDetailsModel(name: $name, sectionName: $sectionName, email: $email, birthday: $birthday, joinDate: $joinDate, frontIdImage: $frontIdImage, backIdImage: $backIdImage, profileImage: $profileImage, address: $address, phone: $phone, gender: $gender, status: $status)';
}


}

/// @nodoc
abstract mixin class _$PersonalDetailsModelCopyWith<$Res> implements $PersonalDetailsModelCopyWith<$Res> {
  factory _$PersonalDetailsModelCopyWith(_PersonalDetailsModel value, $Res Function(_PersonalDetailsModel) _then) = __$PersonalDetailsModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? name,@AsString() String? sectionName,@AsString() String? email,@AsString() String? birthday,@AsString() String? joinDate,@AsString() String? frontIdImage,@AsString() String? backIdImage,@AsString() String? profileImage,@AsString() String? address,@AsString() String? phone,@AsString() String? gender,@AsString() String? status
});




}
/// @nodoc
class __$PersonalDetailsModelCopyWithImpl<$Res>
    implements _$PersonalDetailsModelCopyWith<$Res> {
  __$PersonalDetailsModelCopyWithImpl(this._self, this._then);

  final _PersonalDetailsModel _self;
  final $Res Function(_PersonalDetailsModel) _then;

/// Create a copy of PersonalDetailsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? sectionName = freezed,Object? email = freezed,Object? birthday = freezed,Object? joinDate = freezed,Object? frontIdImage = freezed,Object? backIdImage = freezed,Object? profileImage = freezed,Object? address = freezed,Object? phone = freezed,Object? gender = freezed,Object? status = freezed,}) {
  return _then(_PersonalDetailsModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String?,joinDate: freezed == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as String?,frontIdImage: freezed == frontIdImage ? _self.frontIdImage : frontIdImage // ignore: cast_nullable_to_non_nullable
as String?,backIdImage: freezed == backIdImage ? _self.backIdImage : backIdImage // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EducationModel implements DiagnosticableTreeMixin {

@AsString() String? get education;@AsString() String? get university;
/// Create a copy of EducationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EducationModelCopyWith<EducationModel> get copyWith => _$EducationModelCopyWithImpl<EducationModel>(this as EducationModel, _$identity);

  /// Serializes this EducationModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as EducationModel;
  properties
    ..add(DiagnosticsProperty('type', 'EducationModel'))
    ..add(DiagnosticsProperty('education', _this.education))..add(DiagnosticsProperty('university', _this.university));
}

@override
bool operator ==(Object other) {
  final _this = this as EducationModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EducationModel&&(identical(other.education, _this.education) || other.education == _this.education)&&(identical(other.university, _this.university) || other.university == _this.university));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EducationModel;
  return Object.hash(runtimeType,_this.education,_this.university);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as EducationModel;
  return 'EducationModel(education: ${_this.education}, university: ${_this.university})';
}


}

/// @nodoc
abstract mixin class $EducationModelCopyWith<$Res>  {
  factory $EducationModelCopyWith(EducationModel value, $Res Function(EducationModel) _then) = _$EducationModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? education,@AsString() String? university
});




}
/// @nodoc
class _$EducationModelCopyWithImpl<$Res>
    implements $EducationModelCopyWith<$Res> {
  _$EducationModelCopyWithImpl(this._self, this._then);

  final EducationModel _self;
  final $Res Function(EducationModel) _then;

/// Create a copy of EducationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? education = freezed,Object? university = freezed,}) {
  return _then(EducationModel(
education: freezed == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as String?,university: freezed == university ? _self.university : university // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EducationModel].
extension EducationModelPatterns on EducationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EducationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EducationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EducationModel value)  $default,){
final _that = this;
switch (_that) {
case _EducationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EducationModel value)?  $default,){
final _that = this;
switch (_that) {
case _EducationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? education, @AsString()  String? university)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EducationModel() when $default != null:
return $default(_that.education,_that.university);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? education, @AsString()  String? university)  $default,) {final _that = this;
switch (_that) {
case _EducationModel():
return $default(_that.education,_that.university);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? education, @AsString()  String? university)?  $default,) {final _that = this;
switch (_that) {
case _EducationModel() when $default != null:
return $default(_that.education,_that.university);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EducationModel with DiagnosticableTreeMixin implements EducationModel {
  const _EducationModel({@AsString() this.education, @AsString() this.university});
  factory _EducationModel.fromJson(Map<String, dynamic> json) => _$EducationModelFromJson(json);

@override@AsString() final  String? education;
@override@AsString() final  String? university;

/// Create a copy of EducationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EducationModelCopyWith<_EducationModel> get copyWith => __$EducationModelCopyWithImpl<_EducationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EducationModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'EducationModel'))
    ..add(DiagnosticsProperty('education', education))..add(DiagnosticsProperty('university', university));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EducationModel&&(identical(other.education, education) || other.education == education)&&(identical(other.university, university) || other.university == university));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,education,university);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'EducationModel(education: $education, university: $university)';
}


}

/// @nodoc
abstract mixin class _$EducationModelCopyWith<$Res> implements $EducationModelCopyWith<$Res> {
  factory _$EducationModelCopyWith(_EducationModel value, $Res Function(_EducationModel) _then) = __$EducationModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? education,@AsString() String? university
});




}
/// @nodoc
class __$EducationModelCopyWithImpl<$Res>
    implements _$EducationModelCopyWith<$Res> {
  __$EducationModelCopyWithImpl(this._self, this._then);

  final _EducationModel _self;
  final $Res Function(_EducationModel) _then;

/// Create a copy of EducationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? education = freezed,Object? university = freezed,}) {
  return _then(_EducationModel(
education: freezed == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as String?,university: freezed == university ? _self.university : university // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
