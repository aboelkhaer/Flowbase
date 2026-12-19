// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel implements DiagnosticableTreeMixin {

@AsInt() int? get id; String get name; String get email;@AsString() String? get phone;@AsInt() int? get sectionId; String? get sectionName; SectionRefModel? get section;/// The SaaS tenant, not a client company inside the system.
 TenantCompanyModel? get company; ManagerModel? get manager;@JsonKey(fromJson: stringListFromJson) List<String> get roles; String? get roleKind;@JsonKey(fromJson: stringListFromJson) List<String> get permissions;@JsonKey(fromJson: stringListFromJson) List<String> get features;@JsonKey(fromJson: abilitiesFromJson) Map<String, bool> get can; String? get updatedAt;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as UserModel;
  properties
    ..add(DiagnosticsProperty('type', 'UserModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('name', _this.name))..add(DiagnosticsProperty('email', _this.email))..add(DiagnosticsProperty('phone', _this.phone))..add(DiagnosticsProperty('sectionId', _this.sectionId))..add(DiagnosticsProperty('sectionName', _this.sectionName))..add(DiagnosticsProperty('section', _this.section))..add(DiagnosticsProperty('company', _this.company))..add(DiagnosticsProperty('manager', _this.manager))..add(DiagnosticsProperty('roles', _this.roles))..add(DiagnosticsProperty('roleKind', _this.roleKind))..add(DiagnosticsProperty('permissions', _this.permissions))..add(DiagnosticsProperty('features', _this.features))..add(DiagnosticsProperty('can', _this.can))..add(DiagnosticsProperty('updatedAt', _this.updatedAt));
}

@override
bool operator ==(Object other) {
  final _this = this as UserModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.sectionId, _this.sectionId) || other.sectionId == _this.sectionId)&&(identical(other.sectionName, _this.sectionName) || other.sectionName == _this.sectionName)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.manager, _this.manager) || other.manager == _this.manager)&&const DeepCollectionEquality().equals(other.roles, _this.roles)&&(identical(other.roleKind, _this.roleKind) || other.roleKind == _this.roleKind)&&const DeepCollectionEquality().equals(other.permissions, _this.permissions)&&const DeepCollectionEquality().equals(other.features, _this.features)&&const DeepCollectionEquality().equals(other.can, _this.can)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.phone,_this.sectionId,_this.sectionName,_this.section,_this.company,_this.manager,const DeepCollectionEquality().hash(_this.roles),_this.roleKind,const DeepCollectionEquality().hash(_this.permissions),const DeepCollectionEquality().hash(_this.features),const DeepCollectionEquality().hash(_this.can),_this.updatedAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as UserModel;
  return 'UserModel(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, phone: ${_this.phone}, sectionId: ${_this.sectionId}, sectionName: ${_this.sectionName}, section: ${_this.section}, company: ${_this.company}, manager: ${_this.manager}, roles: ${_this.roles}, roleKind: ${_this.roleKind}, permissions: ${_this.permissions}, features: ${_this.features}, can: ${_this.can}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id, String name, String email,@AsString() String? phone,@AsInt() int? sectionId, String? sectionName, SectionRefModel? section, TenantCompanyModel? company, ManagerModel? manager,@JsonKey(fromJson: stringListFromJson) List<String> roles, String? roleKind,@JsonKey(fromJson: stringListFromJson) List<String> permissions,@JsonKey(fromJson: stringListFromJson) List<String> features,@JsonKey(fromJson: abilitiesFromJson) Map<String, bool> can, String? updatedAt
});


$SectionRefModelCopyWith<$Res>? get section;$TenantCompanyModelCopyWith<$Res>? get company;$ManagerModelCopyWith<$Res>? get manager;

}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? email = null,Object? phone = freezed,Object? sectionId = freezed,Object? sectionName = freezed,Object? section = freezed,Object? company = freezed,Object? manager = freezed,Object? roles = null,Object? roleKind = freezed,Object? permissions = null,Object? features = null,Object? can = null,Object? updatedAt = freezed,}) {
  return _then(UserModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,sectionId: freezed == sectionId ? _self.sectionId : sectionId // ignore: cast_nullable_to_non_nullable
as int?,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as SectionRefModel?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as TenantCompanyModel?,manager: freezed == manager ? _self.manager : manager // ignore: cast_nullable_to_non_nullable
as ManagerModel?,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,roleKind: freezed == roleKind ? _self.roleKind : roleKind // ignore: cast_nullable_to_non_nullable
as String?,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as List<String>,can: null == can ? _self.can : can // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SectionRefModelCopyWith<$Res>? get section {
    if (_self.section == null) {
    return null;
  }

  return $SectionRefModelCopyWith<$Res>(_self.section!, (value) {
    return _then(_self.copyWith(section: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TenantCompanyModelCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $TenantCompanyModelCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManagerModelCopyWith<$Res>? get manager {
    if (_self.manager == null) {
    return null;
  }

  return $ManagerModelCopyWith<$Res>(_self.manager!, (value) {
    return _then(_self.copyWith(manager: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id,  String name,  String email, @AsString()  String? phone, @AsInt()  int? sectionId,  String? sectionName,  SectionRefModel? section,  TenantCompanyModel? company,  ManagerModel? manager, @JsonKey(fromJson: stringListFromJson)  List<String> roles,  String? roleKind, @JsonKey(fromJson: stringListFromJson)  List<String> permissions, @JsonKey(fromJson: stringListFromJson)  List<String> features, @JsonKey(fromJson: abilitiesFromJson)  Map<String, bool> can,  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.sectionId,_that.sectionName,_that.section,_that.company,_that.manager,_that.roles,_that.roleKind,_that.permissions,_that.features,_that.can,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id,  String name,  String email, @AsString()  String? phone, @AsInt()  int? sectionId,  String? sectionName,  SectionRefModel? section,  TenantCompanyModel? company,  ManagerModel? manager, @JsonKey(fromJson: stringListFromJson)  List<String> roles,  String? roleKind, @JsonKey(fromJson: stringListFromJson)  List<String> permissions, @JsonKey(fromJson: stringListFromJson)  List<String> features, @JsonKey(fromJson: abilitiesFromJson)  Map<String, bool> can,  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.id,_that.name,_that.email,_that.phone,_that.sectionId,_that.sectionName,_that.section,_that.company,_that.manager,_that.roles,_that.roleKind,_that.permissions,_that.features,_that.can,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id,  String name,  String email, @AsString()  String? phone, @AsInt()  int? sectionId,  String? sectionName,  SectionRefModel? section,  TenantCompanyModel? company,  ManagerModel? manager, @JsonKey(fromJson: stringListFromJson)  List<String> roles,  String? roleKind, @JsonKey(fromJson: stringListFromJson)  List<String> permissions, @JsonKey(fromJson: stringListFromJson)  List<String> features, @JsonKey(fromJson: abilitiesFromJson)  Map<String, bool> can,  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.sectionId,_that.sectionName,_that.section,_that.company,_that.manager,_that.roles,_that.roleKind,_that.permissions,_that.features,_that.can,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel extends UserModel with DiagnosticableTreeMixin {
  const _UserModel({@AsInt() this.id, this.name = '', this.email = '', @AsString() this.phone, @AsInt() this.sectionId, this.sectionName, this.section, this.company, this.manager, @JsonKey(fromJson: stringListFromJson)  List<String> roles = const <String>[], this.roleKind, @JsonKey(fromJson: stringListFromJson)  List<String> permissions = const <String>[], @JsonKey(fromJson: stringListFromJson)  List<String> features = const <String>[], @JsonKey(fromJson: abilitiesFromJson)  Map<String, bool> can = const <String, bool>{}, this.updatedAt}): _roles = roles,_permissions = permissions,_features = features,_can = can,super._();
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override@AsInt() final  int? id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String email;
@override@AsString() final  String? phone;
@override@AsInt() final  int? sectionId;
@override final  String? sectionName;
@override final  SectionRefModel? section;
/// The SaaS tenant, not a client company inside the system.
@override final  TenantCompanyModel? company;
@override final  ManagerModel? manager;
 final  List<String> _roles;
@override@JsonKey(fromJson: stringListFromJson) List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

@override final  String? roleKind;
 final  List<String> _permissions;
@override@JsonKey(fromJson: stringListFromJson) List<String> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}

 final  List<String> _features;
@override@JsonKey(fromJson: stringListFromJson) List<String> get features {
  if (_features is EqualUnmodifiableListView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_features);
}

 final  Map<String, bool> _can;
@override@JsonKey(fromJson: abilitiesFromJson) Map<String, bool> get can {
  if (_can is EqualUnmodifiableMapView) return _can;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_can);
}

@override final  String? updatedAt;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'UserModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('phone', phone))..add(DiagnosticsProperty('sectionId', sectionId))..add(DiagnosticsProperty('sectionName', sectionName))..add(DiagnosticsProperty('section', section))..add(DiagnosticsProperty('company', company))..add(DiagnosticsProperty('manager', manager))..add(DiagnosticsProperty('roles', roles))..add(DiagnosticsProperty('roleKind', roleKind))..add(DiagnosticsProperty('permissions', permissions))..add(DiagnosticsProperty('features', features))..add(DiagnosticsProperty('can', can))..add(DiagnosticsProperty('updatedAt', updatedAt));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.sectionId, sectionId) || other.sectionId == sectionId)&&(identical(other.sectionName, sectionName) || other.sectionName == sectionName)&&(identical(other.section, section) || other.section == section)&&(identical(other.company, company) || other.company == company)&&(identical(other.manager, manager) || other.manager == manager)&&const DeepCollectionEquality().equals(other.roles, _roles)&&(identical(other.roleKind, roleKind) || other.roleKind == roleKind)&&const DeepCollectionEquality().equals(other.permissions, _permissions)&&const DeepCollectionEquality().equals(other.features, _features)&&const DeepCollectionEquality().equals(other.can, _can)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,phone,sectionId,sectionName,section,company,manager,const DeepCollectionEquality().hash(_roles),roleKind,const DeepCollectionEquality().hash(_permissions),const DeepCollectionEquality().hash(_features),const DeepCollectionEquality().hash(_can),updatedAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'UserModel(id: $id, name: $name, email: $email, phone: $phone, sectionId: $sectionId, sectionName: $sectionName, section: $section, company: $company, manager: $manager, roles: $roles, roleKind: $roleKind, permissions: $permissions, features: $features, can: $can, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id, String name, String email,@AsString() String? phone,@AsInt() int? sectionId, String? sectionName, SectionRefModel? section, TenantCompanyModel? company, ManagerModel? manager,@JsonKey(fromJson: stringListFromJson) List<String> roles, String? roleKind,@JsonKey(fromJson: stringListFromJson) List<String> permissions,@JsonKey(fromJson: stringListFromJson) List<String> features,@JsonKey(fromJson: abilitiesFromJson) Map<String, bool> can, String? updatedAt
});


@override $SectionRefModelCopyWith<$Res>? get section;@override $TenantCompanyModelCopyWith<$Res>? get company;@override $ManagerModelCopyWith<$Res>? get manager;

}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? email = null,Object? phone = freezed,Object? sectionId = freezed,Object? sectionName = freezed,Object? section = freezed,Object? company = freezed,Object? manager = freezed,Object? roles = null,Object? roleKind = freezed,Object? permissions = null,Object? features = null,Object? can = null,Object? updatedAt = freezed,}) {
  return _then(_UserModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,sectionId: freezed == sectionId ? _self.sectionId : sectionId // ignore: cast_nullable_to_non_nullable
as int?,sectionName: freezed == sectionName ? _self.sectionName : sectionName // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as SectionRefModel?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as TenantCompanyModel?,manager: freezed == manager ? _self.manager : manager // ignore: cast_nullable_to_non_nullable
as ManagerModel?,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,roleKind: freezed == roleKind ? _self.roleKind : roleKind // ignore: cast_nullable_to_non_nullable
as String?,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as List<String>,can: null == can ? _self._can : can // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SectionRefModelCopyWith<$Res>? get section {
    if (_self.section == null) {
    return null;
  }

  return $SectionRefModelCopyWith<$Res>(_self.section!, (value) {
    return _then(_self.copyWith(section: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TenantCompanyModelCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $TenantCompanyModelCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManagerModelCopyWith<$Res>? get manager {
    if (_self.manager == null) {
    return null;
  }

  return $ManagerModelCopyWith<$Res>(_self.manager!, (value) {
    return _then(_self.copyWith(manager: value));
  });
}
}


/// @nodoc
mixin _$SectionRefModel implements DiagnosticableTreeMixin {

@AsInt() int? get id; String? get name;
/// Create a copy of SectionRefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SectionRefModelCopyWith<SectionRefModel> get copyWith => _$SectionRefModelCopyWithImpl<SectionRefModel>(this as SectionRefModel, _$identity);

  /// Serializes this SectionRefModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as SectionRefModel;
  properties
    ..add(DiagnosticsProperty('type', 'SectionRefModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('name', _this.name));
}

@override
bool operator ==(Object other) {
  final _this = this as SectionRefModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SectionRefModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SectionRefModel;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as SectionRefModel;
  return 'SectionRefModel(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $SectionRefModelCopyWith<$Res>  {
  factory $SectionRefModelCopyWith(SectionRefModel value, $Res Function(SectionRefModel) _then) = _$SectionRefModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id, String? name
});




}
/// @nodoc
class _$SectionRefModelCopyWithImpl<$Res>
    implements $SectionRefModelCopyWith<$Res> {
  _$SectionRefModelCopyWithImpl(this._self, this._then);

  final SectionRefModel _self;
  final $Res Function(SectionRefModel) _then;

/// Create a copy of SectionRefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(SectionRefModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SectionRefModel].
extension SectionRefModelPatterns on SectionRefModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SectionRefModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SectionRefModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SectionRefModel value)  $default,){
final _that = this;
switch (_that) {
case _SectionRefModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SectionRefModel value)?  $default,){
final _that = this;
switch (_that) {
case _SectionRefModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SectionRefModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id,  String? name)  $default,) {final _that = this;
switch (_that) {
case _SectionRefModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _SectionRefModel() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SectionRefModel with DiagnosticableTreeMixin implements SectionRefModel {
  const _SectionRefModel({@AsInt() this.id, this.name});
  factory _SectionRefModel.fromJson(Map<String, dynamic> json) => _$SectionRefModelFromJson(json);

@override@AsInt() final  int? id;
@override final  String? name;

/// Create a copy of SectionRefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SectionRefModelCopyWith<_SectionRefModel> get copyWith => __$SectionRefModelCopyWithImpl<_SectionRefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SectionRefModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SectionRefModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SectionRefModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SectionRefModel(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$SectionRefModelCopyWith<$Res> implements $SectionRefModelCopyWith<$Res> {
  factory _$SectionRefModelCopyWith(_SectionRefModel value, $Res Function(_SectionRefModel) _then) = __$SectionRefModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id, String? name
});




}
/// @nodoc
class __$SectionRefModelCopyWithImpl<$Res>
    implements _$SectionRefModelCopyWith<$Res> {
  __$SectionRefModelCopyWithImpl(this._self, this._then);

  final _SectionRefModel _self;
  final $Res Function(_SectionRefModel) _then;

/// Create a copy of SectionRefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_SectionRefModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TenantCompanyModel implements DiagnosticableTreeMixin {

@AsInt() int? get id; String? get name; String? get slug;
/// Create a copy of TenantCompanyModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TenantCompanyModelCopyWith<TenantCompanyModel> get copyWith => _$TenantCompanyModelCopyWithImpl<TenantCompanyModel>(this as TenantCompanyModel, _$identity);

  /// Serializes this TenantCompanyModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as TenantCompanyModel;
  properties
    ..add(DiagnosticsProperty('type', 'TenantCompanyModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('name', _this.name))..add(DiagnosticsProperty('slug', _this.slug));
}

@override
bool operator ==(Object other) {
  final _this = this as TenantCompanyModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TenantCompanyModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TenantCompanyModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as TenantCompanyModel;
  return 'TenantCompanyModel(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug})';
}


}

/// @nodoc
abstract mixin class $TenantCompanyModelCopyWith<$Res>  {
  factory $TenantCompanyModelCopyWith(TenantCompanyModel value, $Res Function(TenantCompanyModel) _then) = _$TenantCompanyModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id, String? name, String? slug
});




}
/// @nodoc
class _$TenantCompanyModelCopyWithImpl<$Res>
    implements $TenantCompanyModelCopyWith<$Res> {
  _$TenantCompanyModelCopyWithImpl(this._self, this._then);

  final TenantCompanyModel _self;
  final $Res Function(TenantCompanyModel) _then;

/// Create a copy of TenantCompanyModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,}) {
  return _then(TenantCompanyModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TenantCompanyModel].
extension TenantCompanyModelPatterns on TenantCompanyModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TenantCompanyModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TenantCompanyModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TenantCompanyModel value)  $default,){
final _that = this;
switch (_that) {
case _TenantCompanyModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TenantCompanyModel value)?  $default,){
final _that = this;
switch (_that) {
case _TenantCompanyModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id,  String? name,  String? slug)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TenantCompanyModel() when $default != null:
return $default(_that.id,_that.name,_that.slug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id,  String? name,  String? slug)  $default,) {final _that = this;
switch (_that) {
case _TenantCompanyModel():
return $default(_that.id,_that.name,_that.slug);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id,  String? name,  String? slug)?  $default,) {final _that = this;
switch (_that) {
case _TenantCompanyModel() when $default != null:
return $default(_that.id,_that.name,_that.slug);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TenantCompanyModel with DiagnosticableTreeMixin implements TenantCompanyModel {
  const _TenantCompanyModel({@AsInt() this.id, this.name, this.slug});
  factory _TenantCompanyModel.fromJson(Map<String, dynamic> json) => _$TenantCompanyModelFromJson(json);

@override@AsInt() final  int? id;
@override final  String? name;
@override final  String? slug;

/// Create a copy of TenantCompanyModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TenantCompanyModelCopyWith<_TenantCompanyModel> get copyWith => __$TenantCompanyModelCopyWithImpl<_TenantCompanyModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TenantCompanyModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TenantCompanyModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('slug', slug));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TenantCompanyModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TenantCompanyModel(id: $id, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$TenantCompanyModelCopyWith<$Res> implements $TenantCompanyModelCopyWith<$Res> {
  factory _$TenantCompanyModelCopyWith(_TenantCompanyModel value, $Res Function(_TenantCompanyModel) _then) = __$TenantCompanyModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id, String? name, String? slug
});




}
/// @nodoc
class __$TenantCompanyModelCopyWithImpl<$Res>
    implements _$TenantCompanyModelCopyWith<$Res> {
  __$TenantCompanyModelCopyWithImpl(this._self, this._then);

  final _TenantCompanyModel _self;
  final $Res Function(_TenantCompanyModel) _then;

/// Create a copy of TenantCompanyModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,}) {
  return _then(_TenantCompanyModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ManagerModel implements DiagnosticableTreeMixin {

@AsInt() int? get id; String? get name; String? get email;@AsString() String? get phone;
/// Create a copy of ManagerModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagerModelCopyWith<ManagerModel> get copyWith => _$ManagerModelCopyWithImpl<ManagerModel>(this as ManagerModel, _$identity);

  /// Serializes this ManagerModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as ManagerModel;
  properties
    ..add(DiagnosticsProperty('type', 'ManagerModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('name', _this.name))..add(DiagnosticsProperty('email', _this.email))..add(DiagnosticsProperty('phone', _this.phone));
}

@override
bool operator ==(Object other) {
  final _this = this as ManagerModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagerModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManagerModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.phone);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as ManagerModel;
  return 'ManagerModel(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, phone: ${_this.phone})';
}


}

/// @nodoc
abstract mixin class $ManagerModelCopyWith<$Res>  {
  factory $ManagerModelCopyWith(ManagerModel value, $Res Function(ManagerModel) _then) = _$ManagerModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id, String? name, String? email,@AsString() String? phone
});




}
/// @nodoc
class _$ManagerModelCopyWithImpl<$Res>
    implements $ManagerModelCopyWith<$Res> {
  _$ManagerModelCopyWithImpl(this._self, this._then);

  final ManagerModel _self;
  final $Res Function(ManagerModel) _then;

/// Create a copy of ManagerModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? email = freezed,Object? phone = freezed,}) {
  return _then(ManagerModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManagerModel].
extension ManagerModelPatterns on ManagerModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManagerModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManagerModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManagerModel value)  $default,){
final _that = this;
switch (_that) {
case _ManagerModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManagerModel value)?  $default,){
final _that = this;
switch (_that) {
case _ManagerModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id,  String? name,  String? email, @AsString()  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManagerModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id,  String? name,  String? email, @AsString()  String? phone)  $default,) {final _that = this;
switch (_that) {
case _ManagerModel():
return $default(_that.id,_that.name,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id,  String? name,  String? email, @AsString()  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _ManagerModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManagerModel with DiagnosticableTreeMixin implements ManagerModel {
  const _ManagerModel({@AsInt() this.id, this.name, this.email, @AsString() this.phone});
  factory _ManagerModel.fromJson(Map<String, dynamic> json) => _$ManagerModelFromJson(json);

@override@AsInt() final  int? id;
@override final  String? name;
@override final  String? email;
@override@AsString() final  String? phone;

/// Create a copy of ManagerModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagerModelCopyWith<_ManagerModel> get copyWith => __$ManagerModelCopyWithImpl<_ManagerModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagerModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'ManagerModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('phone', phone));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagerModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,phone);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'ManagerModel(id: $id, name: $name, email: $email, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$ManagerModelCopyWith<$Res> implements $ManagerModelCopyWith<$Res> {
  factory _$ManagerModelCopyWith(_ManagerModel value, $Res Function(_ManagerModel) _then) = __$ManagerModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id, String? name, String? email,@AsString() String? phone
});




}
/// @nodoc
class __$ManagerModelCopyWithImpl<$Res>
    implements _$ManagerModelCopyWith<$Res> {
  __$ManagerModelCopyWithImpl(this._self, this._then);

  final _ManagerModel _self;
  final $Res Function(_ManagerModel) _then;

/// Create a copy of ManagerModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? email = freezed,Object? phone = freezed,}) {
  return _then(_ManagerModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
