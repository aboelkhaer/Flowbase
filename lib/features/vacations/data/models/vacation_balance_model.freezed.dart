// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vacation_balance_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VacationBalanceModel implements DiagnosticableTreeMixin {

@AsInt() int? get year;@AsString() String? get annualTotal;@AsString() String? get annualUsed;@AsString() String? get annualRemaining;@JsonKey(readValue: _objectOrNull) LeaveBucketModel? get emergency;@JsonKey(readValue: _objectOrNull) LeaveBucketModel? get sick;@JsonKey(readValue: _objectOrNull) LeaveBucketModel? get regular;@JsonKey(readValue: _readPermissionHours) PermissionHoursModel? get permission;
/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationBalanceModelCopyWith<VacationBalanceModel> get copyWith => _$VacationBalanceModelCopyWithImpl<VacationBalanceModel>(this as VacationBalanceModel, _$identity);

  /// Serializes this VacationBalanceModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as VacationBalanceModel;
  properties
    ..add(DiagnosticsProperty('type', 'VacationBalanceModel'))
    ..add(DiagnosticsProperty('year', _this.year))..add(DiagnosticsProperty('annualTotal', _this.annualTotal))..add(DiagnosticsProperty('annualUsed', _this.annualUsed))..add(DiagnosticsProperty('annualRemaining', _this.annualRemaining))..add(DiagnosticsProperty('emergency', _this.emergency))..add(DiagnosticsProperty('sick', _this.sick))..add(DiagnosticsProperty('regular', _this.regular))..add(DiagnosticsProperty('permission', _this.permission));
}

@override
bool operator ==(Object other) {
  final _this = this as VacationBalanceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationBalanceModel&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.annualTotal, _this.annualTotal) || other.annualTotal == _this.annualTotal)&&(identical(other.annualUsed, _this.annualUsed) || other.annualUsed == _this.annualUsed)&&(identical(other.annualRemaining, _this.annualRemaining) || other.annualRemaining == _this.annualRemaining)&&(identical(other.emergency, _this.emergency) || other.emergency == _this.emergency)&&(identical(other.sick, _this.sick) || other.sick == _this.sick)&&(identical(other.regular, _this.regular) || other.regular == _this.regular)&&(identical(other.permission, _this.permission) || other.permission == _this.permission));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VacationBalanceModel;
  return Object.hash(runtimeType,_this.year,_this.annualTotal,_this.annualUsed,_this.annualRemaining,_this.emergency,_this.sick,_this.regular,_this.permission);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as VacationBalanceModel;
  return 'VacationBalanceModel(year: ${_this.year}, annualTotal: ${_this.annualTotal}, annualUsed: ${_this.annualUsed}, annualRemaining: ${_this.annualRemaining}, emergency: ${_this.emergency}, sick: ${_this.sick}, regular: ${_this.regular}, permission: ${_this.permission})';
}


}

/// @nodoc
abstract mixin class $VacationBalanceModelCopyWith<$Res>  {
  factory $VacationBalanceModelCopyWith(VacationBalanceModel value, $Res Function(VacationBalanceModel) _then) = _$VacationBalanceModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? year,@AsString() String? annualTotal,@AsString() String? annualUsed,@AsString() String? annualRemaining,@JsonKey(readValue: _objectOrNull) LeaveBucketModel? emergency,@JsonKey(readValue: _objectOrNull) LeaveBucketModel? sick,@JsonKey(readValue: _objectOrNull) LeaveBucketModel? regular,@JsonKey(readValue: _readPermissionHours) PermissionHoursModel? permission
});


$LeaveBucketModelCopyWith<$Res>? get emergency;$LeaveBucketModelCopyWith<$Res>? get sick;$LeaveBucketModelCopyWith<$Res>? get regular;$PermissionHoursModelCopyWith<$Res>? get permission;

}
/// @nodoc
class _$VacationBalanceModelCopyWithImpl<$Res>
    implements $VacationBalanceModelCopyWith<$Res> {
  _$VacationBalanceModelCopyWithImpl(this._self, this._then);

  final VacationBalanceModel _self;
  final $Res Function(VacationBalanceModel) _then;

/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = freezed,Object? annualTotal = freezed,Object? annualUsed = freezed,Object? annualRemaining = freezed,Object? emergency = freezed,Object? sick = freezed,Object? regular = freezed,Object? permission = freezed,}) {
  return _then(VacationBalanceModel(
year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,annualTotal: freezed == annualTotal ? _self.annualTotal : annualTotal // ignore: cast_nullable_to_non_nullable
as String?,annualUsed: freezed == annualUsed ? _self.annualUsed : annualUsed // ignore: cast_nullable_to_non_nullable
as String?,annualRemaining: freezed == annualRemaining ? _self.annualRemaining : annualRemaining // ignore: cast_nullable_to_non_nullable
as String?,emergency: freezed == emergency ? _self.emergency : emergency // ignore: cast_nullable_to_non_nullable
as LeaveBucketModel?,sick: freezed == sick ? _self.sick : sick // ignore: cast_nullable_to_non_nullable
as LeaveBucketModel?,regular: freezed == regular ? _self.regular : regular // ignore: cast_nullable_to_non_nullable
as LeaveBucketModel?,permission: freezed == permission ? _self.permission : permission // ignore: cast_nullable_to_non_nullable
as PermissionHoursModel?,
  ));
}
/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveBucketModelCopyWith<$Res>? get emergency {
    if (_self.emergency == null) {
    return null;
  }

  return $LeaveBucketModelCopyWith<$Res>(_self.emergency!, (value) {
    return _then(_self.copyWith(emergency: value));
  });
}/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveBucketModelCopyWith<$Res>? get sick {
    if (_self.sick == null) {
    return null;
  }

  return $LeaveBucketModelCopyWith<$Res>(_self.sick!, (value) {
    return _then(_self.copyWith(sick: value));
  });
}/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveBucketModelCopyWith<$Res>? get regular {
    if (_self.regular == null) {
    return null;
  }

  return $LeaveBucketModelCopyWith<$Res>(_self.regular!, (value) {
    return _then(_self.copyWith(regular: value));
  });
}/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PermissionHoursModelCopyWith<$Res>? get permission {
    if (_self.permission == null) {
    return null;
  }

  return $PermissionHoursModelCopyWith<$Res>(_self.permission!, (value) {
    return _then(_self.copyWith(permission: value));
  });
}
}


/// Adds pattern-matching-related methods to [VacationBalanceModel].
extension VacationBalanceModelPatterns on VacationBalanceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VacationBalanceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VacationBalanceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VacationBalanceModel value)  $default,){
final _that = this;
switch (_that) {
case _VacationBalanceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VacationBalanceModel value)?  $default,){
final _that = this;
switch (_that) {
case _VacationBalanceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? year, @AsString()  String? annualTotal, @AsString()  String? annualUsed, @AsString()  String? annualRemaining, @JsonKey(readValue: _objectOrNull)  LeaveBucketModel? emergency, @JsonKey(readValue: _objectOrNull)  LeaveBucketModel? sick, @JsonKey(readValue: _objectOrNull)  LeaveBucketModel? regular, @JsonKey(readValue: _readPermissionHours)  PermissionHoursModel? permission)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VacationBalanceModel() when $default != null:
return $default(_that.year,_that.annualTotal,_that.annualUsed,_that.annualRemaining,_that.emergency,_that.sick,_that.regular,_that.permission);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? year, @AsString()  String? annualTotal, @AsString()  String? annualUsed, @AsString()  String? annualRemaining, @JsonKey(readValue: _objectOrNull)  LeaveBucketModel? emergency, @JsonKey(readValue: _objectOrNull)  LeaveBucketModel? sick, @JsonKey(readValue: _objectOrNull)  LeaveBucketModel? regular, @JsonKey(readValue: _readPermissionHours)  PermissionHoursModel? permission)  $default,) {final _that = this;
switch (_that) {
case _VacationBalanceModel():
return $default(_that.year,_that.annualTotal,_that.annualUsed,_that.annualRemaining,_that.emergency,_that.sick,_that.regular,_that.permission);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? year, @AsString()  String? annualTotal, @AsString()  String? annualUsed, @AsString()  String? annualRemaining, @JsonKey(readValue: _objectOrNull)  LeaveBucketModel? emergency, @JsonKey(readValue: _objectOrNull)  LeaveBucketModel? sick, @JsonKey(readValue: _objectOrNull)  LeaveBucketModel? regular, @JsonKey(readValue: _readPermissionHours)  PermissionHoursModel? permission)?  $default,) {final _that = this;
switch (_that) {
case _VacationBalanceModel() when $default != null:
return $default(_that.year,_that.annualTotal,_that.annualUsed,_that.annualRemaining,_that.emergency,_that.sick,_that.regular,_that.permission);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VacationBalanceModel with DiagnosticableTreeMixin implements VacationBalanceModel {
  const _VacationBalanceModel({@AsInt() this.year, @AsString() this.annualTotal, @AsString() this.annualUsed, @AsString() this.annualRemaining, @JsonKey(readValue: _objectOrNull) this.emergency, @JsonKey(readValue: _objectOrNull) this.sick, @JsonKey(readValue: _objectOrNull) this.regular, @JsonKey(readValue: _readPermissionHours) this.permission});
  factory _VacationBalanceModel.fromJson(Map<String, dynamic> json) => _$VacationBalanceModelFromJson(json);

@override@AsInt() final  int? year;
@override@AsString() final  String? annualTotal;
@override@AsString() final  String? annualUsed;
@override@AsString() final  String? annualRemaining;
@override@JsonKey(readValue: _objectOrNull) final  LeaveBucketModel? emergency;
@override@JsonKey(readValue: _objectOrNull) final  LeaveBucketModel? sick;
@override@JsonKey(readValue: _objectOrNull) final  LeaveBucketModel? regular;
@override@JsonKey(readValue: _readPermissionHours) final  PermissionHoursModel? permission;

/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VacationBalanceModelCopyWith<_VacationBalanceModel> get copyWith => __$VacationBalanceModelCopyWithImpl<_VacationBalanceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VacationBalanceModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationBalanceModel'))
    ..add(DiagnosticsProperty('year', year))..add(DiagnosticsProperty('annualTotal', annualTotal))..add(DiagnosticsProperty('annualUsed', annualUsed))..add(DiagnosticsProperty('annualRemaining', annualRemaining))..add(DiagnosticsProperty('emergency', emergency))..add(DiagnosticsProperty('sick', sick))..add(DiagnosticsProperty('regular', regular))..add(DiagnosticsProperty('permission', permission));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VacationBalanceModel&&(identical(other.year, year) || other.year == year)&&(identical(other.annualTotal, annualTotal) || other.annualTotal == annualTotal)&&(identical(other.annualUsed, annualUsed) || other.annualUsed == annualUsed)&&(identical(other.annualRemaining, annualRemaining) || other.annualRemaining == annualRemaining)&&(identical(other.emergency, emergency) || other.emergency == emergency)&&(identical(other.sick, sick) || other.sick == sick)&&(identical(other.regular, regular) || other.regular == regular)&&(identical(other.permission, permission) || other.permission == permission));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,year,annualTotal,annualUsed,annualRemaining,emergency,sick,regular,permission);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationBalanceModel(year: $year, annualTotal: $annualTotal, annualUsed: $annualUsed, annualRemaining: $annualRemaining, emergency: $emergency, sick: $sick, regular: $regular, permission: $permission)';
}


}

/// @nodoc
abstract mixin class _$VacationBalanceModelCopyWith<$Res> implements $VacationBalanceModelCopyWith<$Res> {
  factory _$VacationBalanceModelCopyWith(_VacationBalanceModel value, $Res Function(_VacationBalanceModel) _then) = __$VacationBalanceModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? year,@AsString() String? annualTotal,@AsString() String? annualUsed,@AsString() String? annualRemaining,@JsonKey(readValue: _objectOrNull) LeaveBucketModel? emergency,@JsonKey(readValue: _objectOrNull) LeaveBucketModel? sick,@JsonKey(readValue: _objectOrNull) LeaveBucketModel? regular,@JsonKey(readValue: _readPermissionHours) PermissionHoursModel? permission
});


@override $LeaveBucketModelCopyWith<$Res>? get emergency;@override $LeaveBucketModelCopyWith<$Res>? get sick;@override $LeaveBucketModelCopyWith<$Res>? get regular;@override $PermissionHoursModelCopyWith<$Res>? get permission;

}
/// @nodoc
class __$VacationBalanceModelCopyWithImpl<$Res>
    implements _$VacationBalanceModelCopyWith<$Res> {
  __$VacationBalanceModelCopyWithImpl(this._self, this._then);

  final _VacationBalanceModel _self;
  final $Res Function(_VacationBalanceModel) _then;

/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = freezed,Object? annualTotal = freezed,Object? annualUsed = freezed,Object? annualRemaining = freezed,Object? emergency = freezed,Object? sick = freezed,Object? regular = freezed,Object? permission = freezed,}) {
  return _then(_VacationBalanceModel(
year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,annualTotal: freezed == annualTotal ? _self.annualTotal : annualTotal // ignore: cast_nullable_to_non_nullable
as String?,annualUsed: freezed == annualUsed ? _self.annualUsed : annualUsed // ignore: cast_nullable_to_non_nullable
as String?,annualRemaining: freezed == annualRemaining ? _self.annualRemaining : annualRemaining // ignore: cast_nullable_to_non_nullable
as String?,emergency: freezed == emergency ? _self.emergency : emergency // ignore: cast_nullable_to_non_nullable
as LeaveBucketModel?,sick: freezed == sick ? _self.sick : sick // ignore: cast_nullable_to_non_nullable
as LeaveBucketModel?,regular: freezed == regular ? _self.regular : regular // ignore: cast_nullable_to_non_nullable
as LeaveBucketModel?,permission: freezed == permission ? _self.permission : permission // ignore: cast_nullable_to_non_nullable
as PermissionHoursModel?,
  ));
}

/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveBucketModelCopyWith<$Res>? get emergency {
    if (_self.emergency == null) {
    return null;
  }

  return $LeaveBucketModelCopyWith<$Res>(_self.emergency!, (value) {
    return _then(_self.copyWith(emergency: value));
  });
}/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveBucketModelCopyWith<$Res>? get sick {
    if (_self.sick == null) {
    return null;
  }

  return $LeaveBucketModelCopyWith<$Res>(_self.sick!, (value) {
    return _then(_self.copyWith(sick: value));
  });
}/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveBucketModelCopyWith<$Res>? get regular {
    if (_self.regular == null) {
    return null;
  }

  return $LeaveBucketModelCopyWith<$Res>(_self.regular!, (value) {
    return _then(_self.copyWith(regular: value));
  });
}/// Create a copy of VacationBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PermissionHoursModelCopyWith<$Res>? get permission {
    if (_self.permission == null) {
    return null;
  }

  return $PermissionHoursModelCopyWith<$Res>(_self.permission!, (value) {
    return _then(_self.copyWith(permission: value));
  });
}
}


/// @nodoc
mixin _$LeaveBucketModel implements DiagnosticableTreeMixin {

@AsString() String? get total;@AsString() String? get used;@AsString() String? get remaining;
/// Create a copy of LeaveBucketModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveBucketModelCopyWith<LeaveBucketModel> get copyWith => _$LeaveBucketModelCopyWithImpl<LeaveBucketModel>(this as LeaveBucketModel, _$identity);

  /// Serializes this LeaveBucketModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as LeaveBucketModel;
  properties
    ..add(DiagnosticsProperty('type', 'LeaveBucketModel'))
    ..add(DiagnosticsProperty('total', _this.total))..add(DiagnosticsProperty('used', _this.used))..add(DiagnosticsProperty('remaining', _this.remaining));
}

@override
bool operator ==(Object other) {
  final _this = this as LeaveBucketModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveBucketModel&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.used, _this.used) || other.used == _this.used)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaveBucketModel;
  return Object.hash(runtimeType,_this.total,_this.used,_this.remaining);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as LeaveBucketModel;
  return 'LeaveBucketModel(total: ${_this.total}, used: ${_this.used}, remaining: ${_this.remaining})';
}


}

/// @nodoc
abstract mixin class $LeaveBucketModelCopyWith<$Res>  {
  factory $LeaveBucketModelCopyWith(LeaveBucketModel value, $Res Function(LeaveBucketModel) _then) = _$LeaveBucketModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? total,@AsString() String? used,@AsString() String? remaining
});




}
/// @nodoc
class _$LeaveBucketModelCopyWithImpl<$Res>
    implements $LeaveBucketModelCopyWith<$Res> {
  _$LeaveBucketModelCopyWithImpl(this._self, this._then);

  final LeaveBucketModel _self;
  final $Res Function(LeaveBucketModel) _then;

/// Create a copy of LeaveBucketModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = freezed,Object? used = freezed,Object? remaining = freezed,}) {
  return _then(LeaveBucketModel(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as String?,used: freezed == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as String?,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveBucketModel].
extension LeaveBucketModelPatterns on LeaveBucketModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveBucketModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveBucketModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveBucketModel value)  $default,){
final _that = this;
switch (_that) {
case _LeaveBucketModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveBucketModel value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveBucketModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? total, @AsString()  String? used, @AsString()  String? remaining)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveBucketModel() when $default != null:
return $default(_that.total,_that.used,_that.remaining);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? total, @AsString()  String? used, @AsString()  String? remaining)  $default,) {final _that = this;
switch (_that) {
case _LeaveBucketModel():
return $default(_that.total,_that.used,_that.remaining);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? total, @AsString()  String? used, @AsString()  String? remaining)?  $default,) {final _that = this;
switch (_that) {
case _LeaveBucketModel() when $default != null:
return $default(_that.total,_that.used,_that.remaining);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveBucketModel with DiagnosticableTreeMixin implements LeaveBucketModel {
  const _LeaveBucketModel({@AsString() this.total, @AsString() this.used, @AsString() this.remaining});
  factory _LeaveBucketModel.fromJson(Map<String, dynamic> json) => _$LeaveBucketModelFromJson(json);

@override@AsString() final  String? total;
@override@AsString() final  String? used;
@override@AsString() final  String? remaining;

/// Create a copy of LeaveBucketModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveBucketModelCopyWith<_LeaveBucketModel> get copyWith => __$LeaveBucketModelCopyWithImpl<_LeaveBucketModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveBucketModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'LeaveBucketModel'))
    ..add(DiagnosticsProperty('total', total))..add(DiagnosticsProperty('used', used))..add(DiagnosticsProperty('remaining', remaining));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveBucketModel&&(identical(other.total, total) || other.total == total)&&(identical(other.used, used) || other.used == used)&&(identical(other.remaining, remaining) || other.remaining == remaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,total,used,remaining);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'LeaveBucketModel(total: $total, used: $used, remaining: $remaining)';
}


}

/// @nodoc
abstract mixin class _$LeaveBucketModelCopyWith<$Res> implements $LeaveBucketModelCopyWith<$Res> {
  factory _$LeaveBucketModelCopyWith(_LeaveBucketModel value, $Res Function(_LeaveBucketModel) _then) = __$LeaveBucketModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? total,@AsString() String? used,@AsString() String? remaining
});




}
/// @nodoc
class __$LeaveBucketModelCopyWithImpl<$Res>
    implements _$LeaveBucketModelCopyWith<$Res> {
  __$LeaveBucketModelCopyWithImpl(this._self, this._then);

  final _LeaveBucketModel _self;
  final $Res Function(_LeaveBucketModel) _then;

/// Create a copy of LeaveBucketModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = freezed,Object? used = freezed,Object? remaining = freezed,}) {
  return _then(_LeaveBucketModel(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as String?,used: freezed == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as String?,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PermissionHoursModel implements DiagnosticableTreeMixin {

@AsString() String? get used;@AsString() String? get remaining;@AsString() String? get monthlyLimit;
/// Create a copy of PermissionHoursModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PermissionHoursModelCopyWith<PermissionHoursModel> get copyWith => _$PermissionHoursModelCopyWithImpl<PermissionHoursModel>(this as PermissionHoursModel, _$identity);

  /// Serializes this PermissionHoursModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as PermissionHoursModel;
  properties
    ..add(DiagnosticsProperty('type', 'PermissionHoursModel'))
    ..add(DiagnosticsProperty('used', _this.used))..add(DiagnosticsProperty('remaining', _this.remaining))..add(DiagnosticsProperty('monthlyLimit', _this.monthlyLimit));
}

@override
bool operator ==(Object other) {
  final _this = this as PermissionHoursModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionHoursModel&&(identical(other.used, _this.used) || other.used == _this.used)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining)&&(identical(other.monthlyLimit, _this.monthlyLimit) || other.monthlyLimit == _this.monthlyLimit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PermissionHoursModel;
  return Object.hash(runtimeType,_this.used,_this.remaining,_this.monthlyLimit);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as PermissionHoursModel;
  return 'PermissionHoursModel(used: ${_this.used}, remaining: ${_this.remaining}, monthlyLimit: ${_this.monthlyLimit})';
}


}

/// @nodoc
abstract mixin class $PermissionHoursModelCopyWith<$Res>  {
  factory $PermissionHoursModelCopyWith(PermissionHoursModel value, $Res Function(PermissionHoursModel) _then) = _$PermissionHoursModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? used,@AsString() String? remaining,@AsString() String? monthlyLimit
});




}
/// @nodoc
class _$PermissionHoursModelCopyWithImpl<$Res>
    implements $PermissionHoursModelCopyWith<$Res> {
  _$PermissionHoursModelCopyWithImpl(this._self, this._then);

  final PermissionHoursModel _self;
  final $Res Function(PermissionHoursModel) _then;

/// Create a copy of PermissionHoursModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? used = freezed,Object? remaining = freezed,Object? monthlyLimit = freezed,}) {
  return _then(PermissionHoursModel(
used: freezed == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as String?,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String?,monthlyLimit: freezed == monthlyLimit ? _self.monthlyLimit : monthlyLimit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PermissionHoursModel].
extension PermissionHoursModelPatterns on PermissionHoursModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PermissionHoursModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PermissionHoursModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PermissionHoursModel value)  $default,){
final _that = this;
switch (_that) {
case _PermissionHoursModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PermissionHoursModel value)?  $default,){
final _that = this;
switch (_that) {
case _PermissionHoursModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? used, @AsString()  String? remaining, @AsString()  String? monthlyLimit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PermissionHoursModel() when $default != null:
return $default(_that.used,_that.remaining,_that.monthlyLimit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? used, @AsString()  String? remaining, @AsString()  String? monthlyLimit)  $default,) {final _that = this;
switch (_that) {
case _PermissionHoursModel():
return $default(_that.used,_that.remaining,_that.monthlyLimit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? used, @AsString()  String? remaining, @AsString()  String? monthlyLimit)?  $default,) {final _that = this;
switch (_that) {
case _PermissionHoursModel() when $default != null:
return $default(_that.used,_that.remaining,_that.monthlyLimit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PermissionHoursModel with DiagnosticableTreeMixin implements PermissionHoursModel {
  const _PermissionHoursModel({@AsString() this.used, @AsString() this.remaining, @AsString() this.monthlyLimit});
  factory _PermissionHoursModel.fromJson(Map<String, dynamic> json) => _$PermissionHoursModelFromJson(json);

@override@AsString() final  String? used;
@override@AsString() final  String? remaining;
@override@AsString() final  String? monthlyLimit;

/// Create a copy of PermissionHoursModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PermissionHoursModelCopyWith<_PermissionHoursModel> get copyWith => __$PermissionHoursModelCopyWithImpl<_PermissionHoursModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PermissionHoursModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PermissionHoursModel'))
    ..add(DiagnosticsProperty('used', used))..add(DiagnosticsProperty('remaining', remaining))..add(DiagnosticsProperty('monthlyLimit', monthlyLimit));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PermissionHoursModel&&(identical(other.used, used) || other.used == used)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.monthlyLimit, monthlyLimit) || other.monthlyLimit == monthlyLimit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,used,remaining,monthlyLimit);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PermissionHoursModel(used: $used, remaining: $remaining, monthlyLimit: $monthlyLimit)';
}


}

/// @nodoc
abstract mixin class _$PermissionHoursModelCopyWith<$Res> implements $PermissionHoursModelCopyWith<$Res> {
  factory _$PermissionHoursModelCopyWith(_PermissionHoursModel value, $Res Function(_PermissionHoursModel) _then) = __$PermissionHoursModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? used,@AsString() String? remaining,@AsString() String? monthlyLimit
});




}
/// @nodoc
class __$PermissionHoursModelCopyWithImpl<$Res>
    implements _$PermissionHoursModelCopyWith<$Res> {
  __$PermissionHoursModelCopyWithImpl(this._self, this._then);

  final _PermissionHoursModel _self;
  final $Res Function(_PermissionHoursModel) _then;

/// Create a copy of PermissionHoursModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? used = freezed,Object? remaining = freezed,Object? monthlyLimit = freezed,}) {
  return _then(_PermissionHoursModel(
used: freezed == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as String?,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String?,monthlyLimit: freezed == monthlyLimit ? _self.monthlyLimit : monthlyLimit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
