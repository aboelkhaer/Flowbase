// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_days_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WalletDaysModelResponse implements DiagnosticableTreeMixin {

@AsString() String? get balance; List<WalletDayModel> get days;
/// Create a copy of WalletDaysModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletDaysModelResponseCopyWith<WalletDaysModelResponse> get copyWith => _$WalletDaysModelResponseCopyWithImpl<WalletDaysModelResponse>(this as WalletDaysModelResponse, _$identity);

  /// Serializes this WalletDaysModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as WalletDaysModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'WalletDaysModelResponse'))
    ..add(DiagnosticsProperty('balance', _this.balance))..add(DiagnosticsProperty('days', _this.days));
}

@override
bool operator ==(Object other) {
  final _this = this as WalletDaysModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletDaysModelResponse&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WalletDaysModelResponse;
  return Object.hash(runtimeType,_this.balance,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as WalletDaysModelResponse;
  return 'WalletDaysModelResponse(balance: ${_this.balance}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $WalletDaysModelResponseCopyWith<$Res>  {
  factory $WalletDaysModelResponseCopyWith(WalletDaysModelResponse value, $Res Function(WalletDaysModelResponse) _then) = _$WalletDaysModelResponseCopyWithImpl;
@useResult
$Res call({
@AsString() String? balance, List<WalletDayModel> days
});




}
/// @nodoc
class _$WalletDaysModelResponseCopyWithImpl<$Res>
    implements $WalletDaysModelResponseCopyWith<$Res> {
  _$WalletDaysModelResponseCopyWithImpl(this._self, this._then);

  final WalletDaysModelResponse _self;
  final $Res Function(WalletDaysModelResponse) _then;

/// Create a copy of WalletDaysModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? balance = freezed,Object? days = null,}) {
  return _then(WalletDaysModelResponse(
balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as String?,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<WalletDayModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [WalletDaysModelResponse].
extension WalletDaysModelResponsePatterns on WalletDaysModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletDaysModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletDaysModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletDaysModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _WalletDaysModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletDaysModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WalletDaysModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? balance,  List<WalletDayModel> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletDaysModelResponse() when $default != null:
return $default(_that.balance,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? balance,  List<WalletDayModel> days)  $default,) {final _that = this;
switch (_that) {
case _WalletDaysModelResponse():
return $default(_that.balance,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? balance,  List<WalletDayModel> days)?  $default,) {final _that = this;
switch (_that) {
case _WalletDaysModelResponse() when $default != null:
return $default(_that.balance,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WalletDaysModelResponse with DiagnosticableTreeMixin implements WalletDaysModelResponse {
  const _WalletDaysModelResponse({@AsString() this.balance,  List<WalletDayModel> days = const <WalletDayModel>[]}): _days = days;
  factory _WalletDaysModelResponse.fromJson(Map<String, dynamic> json) => _$WalletDaysModelResponseFromJson(json);

@override@AsString() final  String? balance;
 final  List<WalletDayModel> _days;
@override@JsonKey() List<WalletDayModel> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of WalletDaysModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletDaysModelResponseCopyWith<_WalletDaysModelResponse> get copyWith => __$WalletDaysModelResponseCopyWithImpl<_WalletDaysModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalletDaysModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WalletDaysModelResponse'))
    ..add(DiagnosticsProperty('balance', balance))..add(DiagnosticsProperty('days', days));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletDaysModelResponse&&(identical(other.balance, balance) || other.balance == balance)&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,balance,const DeepCollectionEquality().hash(_days));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WalletDaysModelResponse(balance: $balance, days: $days)';
}


}

/// @nodoc
abstract mixin class _$WalletDaysModelResponseCopyWith<$Res> implements $WalletDaysModelResponseCopyWith<$Res> {
  factory _$WalletDaysModelResponseCopyWith(_WalletDaysModelResponse value, $Res Function(_WalletDaysModelResponse) _then) = __$WalletDaysModelResponseCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? balance, List<WalletDayModel> days
});




}
/// @nodoc
class __$WalletDaysModelResponseCopyWithImpl<$Res>
    implements _$WalletDaysModelResponseCopyWith<$Res> {
  __$WalletDaysModelResponseCopyWithImpl(this._self, this._then);

  final _WalletDaysModelResponse _self;
  final $Res Function(_WalletDaysModelResponse) _then;

/// Create a copy of WalletDaysModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? balance = freezed,Object? days = null,}) {
  return _then(_WalletDaysModelResponse(
balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as String?,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<WalletDayModel>,
  ));
}


}


/// @nodoc
mixin _$WalletDayModel implements DiagnosticableTreeMixin {

@JsonKey(readValue: _readDate)@AsString() String? get date;@AsString() String? get salaryOfDay;@AsString() String? get bonus;@AsString() String? get deduction;
/// Create a copy of WalletDayModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletDayModelCopyWith<WalletDayModel> get copyWith => _$WalletDayModelCopyWithImpl<WalletDayModel>(this as WalletDayModel, _$identity);

  /// Serializes this WalletDayModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as WalletDayModel;
  properties
    ..add(DiagnosticsProperty('type', 'WalletDayModel'))
    ..add(DiagnosticsProperty('date', _this.date))..add(DiagnosticsProperty('salaryOfDay', _this.salaryOfDay))..add(DiagnosticsProperty('bonus', _this.bonus))..add(DiagnosticsProperty('deduction', _this.deduction));
}

@override
bool operator ==(Object other) {
  final _this = this as WalletDayModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletDayModel&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.salaryOfDay, _this.salaryOfDay) || other.salaryOfDay == _this.salaryOfDay)&&(identical(other.bonus, _this.bonus) || other.bonus == _this.bonus)&&(identical(other.deduction, _this.deduction) || other.deduction == _this.deduction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WalletDayModel;
  return Object.hash(runtimeType,_this.date,_this.salaryOfDay,_this.bonus,_this.deduction);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as WalletDayModel;
  return 'WalletDayModel(date: ${_this.date}, salaryOfDay: ${_this.salaryOfDay}, bonus: ${_this.bonus}, deduction: ${_this.deduction})';
}


}

/// @nodoc
abstract mixin class $WalletDayModelCopyWith<$Res>  {
  factory $WalletDayModelCopyWith(WalletDayModel value, $Res Function(WalletDayModel) _then) = _$WalletDayModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(readValue: _readDate)@AsString() String? date,@AsString() String? salaryOfDay,@AsString() String? bonus,@AsString() String? deduction
});




}
/// @nodoc
class _$WalletDayModelCopyWithImpl<$Res>
    implements $WalletDayModelCopyWith<$Res> {
  _$WalletDayModelCopyWithImpl(this._self, this._then);

  final WalletDayModel _self;
  final $Res Function(WalletDayModel) _then;

/// Create a copy of WalletDayModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = freezed,Object? salaryOfDay = freezed,Object? bonus = freezed,Object? deduction = freezed,}) {
  return _then(WalletDayModel(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,salaryOfDay: freezed == salaryOfDay ? _self.salaryOfDay : salaryOfDay // ignore: cast_nullable_to_non_nullable
as String?,bonus: freezed == bonus ? _self.bonus : bonus // ignore: cast_nullable_to_non_nullable
as String?,deduction: freezed == deduction ? _self.deduction : deduction // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WalletDayModel].
extension WalletDayModelPatterns on WalletDayModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletDayModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletDayModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletDayModel value)  $default,){
final _that = this;
switch (_that) {
case _WalletDayModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletDayModel value)?  $default,){
final _that = this;
switch (_that) {
case _WalletDayModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(readValue: _readDate)@AsString()  String? date, @AsString()  String? salaryOfDay, @AsString()  String? bonus, @AsString()  String? deduction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletDayModel() when $default != null:
return $default(_that.date,_that.salaryOfDay,_that.bonus,_that.deduction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(readValue: _readDate)@AsString()  String? date, @AsString()  String? salaryOfDay, @AsString()  String? bonus, @AsString()  String? deduction)  $default,) {final _that = this;
switch (_that) {
case _WalletDayModel():
return $default(_that.date,_that.salaryOfDay,_that.bonus,_that.deduction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(readValue: _readDate)@AsString()  String? date, @AsString()  String? salaryOfDay, @AsString()  String? bonus, @AsString()  String? deduction)?  $default,) {final _that = this;
switch (_that) {
case _WalletDayModel() when $default != null:
return $default(_that.date,_that.salaryOfDay,_that.bonus,_that.deduction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WalletDayModel with DiagnosticableTreeMixin implements WalletDayModel {
  const _WalletDayModel({@JsonKey(readValue: _readDate)@AsString() this.date, @AsString() this.salaryOfDay, @AsString() this.bonus, @AsString() this.deduction});
  factory _WalletDayModel.fromJson(Map<String, dynamic> json) => _$WalletDayModelFromJson(json);

@override@JsonKey(readValue: _readDate)@AsString() final  String? date;
@override@AsString() final  String? salaryOfDay;
@override@AsString() final  String? bonus;
@override@AsString() final  String? deduction;

/// Create a copy of WalletDayModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletDayModelCopyWith<_WalletDayModel> get copyWith => __$WalletDayModelCopyWithImpl<_WalletDayModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalletDayModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WalletDayModel'))
    ..add(DiagnosticsProperty('date', date))..add(DiagnosticsProperty('salaryOfDay', salaryOfDay))..add(DiagnosticsProperty('bonus', bonus))..add(DiagnosticsProperty('deduction', deduction));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletDayModel&&(identical(other.date, date) || other.date == date)&&(identical(other.salaryOfDay, salaryOfDay) || other.salaryOfDay == salaryOfDay)&&(identical(other.bonus, bonus) || other.bonus == bonus)&&(identical(other.deduction, deduction) || other.deduction == deduction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,salaryOfDay,bonus,deduction);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WalletDayModel(date: $date, salaryOfDay: $salaryOfDay, bonus: $bonus, deduction: $deduction)';
}


}

/// @nodoc
abstract mixin class _$WalletDayModelCopyWith<$Res> implements $WalletDayModelCopyWith<$Res> {
  factory _$WalletDayModelCopyWith(_WalletDayModel value, $Res Function(_WalletDayModel) _then) = __$WalletDayModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(readValue: _readDate)@AsString() String? date,@AsString() String? salaryOfDay,@AsString() String? bonus,@AsString() String? deduction
});




}
/// @nodoc
class __$WalletDayModelCopyWithImpl<$Res>
    implements _$WalletDayModelCopyWith<$Res> {
  __$WalletDayModelCopyWithImpl(this._self, this._then);

  final _WalletDayModel _self;
  final $Res Function(_WalletDayModel) _then;

/// Create a copy of WalletDayModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? salaryOfDay = freezed,Object? bonus = freezed,Object? deduction = freezed,}) {
  return _then(_WalletDayModel(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,salaryOfDay: freezed == salaryOfDay ? _self.salaryOfDay : salaryOfDay // ignore: cast_nullable_to_non_nullable
as String?,bonus: freezed == bonus ? _self.bonus : bonus // ignore: cast_nullable_to_non_nullable
as String?,deduction: freezed == deduction ? _self.deduction : deduction // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
