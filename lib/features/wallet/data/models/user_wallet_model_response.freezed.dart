// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_wallet_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserWalletModelResponse implements DiagnosticableTreeMixin {

 WalletSummaryModel? get wallet; WalletMonthModel? get thisMonth;
/// Create a copy of UserWalletModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserWalletModelResponseCopyWith<UserWalletModelResponse> get copyWith => _$UserWalletModelResponseCopyWithImpl<UserWalletModelResponse>(this as UserWalletModelResponse, _$identity);

  /// Serializes this UserWalletModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as UserWalletModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'UserWalletModelResponse'))
    ..add(DiagnosticsProperty('wallet', _this.wallet))..add(DiagnosticsProperty('thisMonth', _this.thisMonth));
}

@override
bool operator ==(Object other) {
  final _this = this as UserWalletModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserWalletModelResponse&&(identical(other.wallet, _this.wallet) || other.wallet == _this.wallet)&&(identical(other.thisMonth, _this.thisMonth) || other.thisMonth == _this.thisMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserWalletModelResponse;
  return Object.hash(runtimeType,_this.wallet,_this.thisMonth);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as UserWalletModelResponse;
  return 'UserWalletModelResponse(wallet: ${_this.wallet}, thisMonth: ${_this.thisMonth})';
}


}

/// @nodoc
abstract mixin class $UserWalletModelResponseCopyWith<$Res>  {
  factory $UserWalletModelResponseCopyWith(UserWalletModelResponse value, $Res Function(UserWalletModelResponse) _then) = _$UserWalletModelResponseCopyWithImpl;
@useResult
$Res call({
 WalletSummaryModel? wallet, WalletMonthModel? thisMonth
});


$WalletSummaryModelCopyWith<$Res>? get wallet;$WalletMonthModelCopyWith<$Res>? get thisMonth;

}
/// @nodoc
class _$UserWalletModelResponseCopyWithImpl<$Res>
    implements $UserWalletModelResponseCopyWith<$Res> {
  _$UserWalletModelResponseCopyWithImpl(this._self, this._then);

  final UserWalletModelResponse _self;
  final $Res Function(UserWalletModelResponse) _then;

/// Create a copy of UserWalletModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wallet = freezed,Object? thisMonth = freezed,}) {
  return _then(UserWalletModelResponse(
wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletSummaryModel?,thisMonth: freezed == thisMonth ? _self.thisMonth : thisMonth // ignore: cast_nullable_to_non_nullable
as WalletMonthModel?,
  ));
}
/// Create a copy of UserWalletModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletSummaryModelCopyWith<$Res>? get wallet {
    if (_self.wallet == null) {
    return null;
  }

  return $WalletSummaryModelCopyWith<$Res>(_self.wallet!, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of UserWalletModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletMonthModelCopyWith<$Res>? get thisMonth {
    if (_self.thisMonth == null) {
    return null;
  }

  return $WalletMonthModelCopyWith<$Res>(_self.thisMonth!, (value) {
    return _then(_self.copyWith(thisMonth: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserWalletModelResponse].
extension UserWalletModelResponsePatterns on UserWalletModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserWalletModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserWalletModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserWalletModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _UserWalletModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserWalletModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _UserWalletModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WalletSummaryModel? wallet,  WalletMonthModel? thisMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserWalletModelResponse() when $default != null:
return $default(_that.wallet,_that.thisMonth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WalletSummaryModel? wallet,  WalletMonthModel? thisMonth)  $default,) {final _that = this;
switch (_that) {
case _UserWalletModelResponse():
return $default(_that.wallet,_that.thisMonth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WalletSummaryModel? wallet,  WalletMonthModel? thisMonth)?  $default,) {final _that = this;
switch (_that) {
case _UserWalletModelResponse() when $default != null:
return $default(_that.wallet,_that.thisMonth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserWalletModelResponse with DiagnosticableTreeMixin implements UserWalletModelResponse {
  const _UserWalletModelResponse({this.wallet, this.thisMonth});
  factory _UserWalletModelResponse.fromJson(Map<String, dynamic> json) => _$UserWalletModelResponseFromJson(json);

@override final  WalletSummaryModel? wallet;
@override final  WalletMonthModel? thisMonth;

/// Create a copy of UserWalletModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserWalletModelResponseCopyWith<_UserWalletModelResponse> get copyWith => __$UserWalletModelResponseCopyWithImpl<_UserWalletModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserWalletModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'UserWalletModelResponse'))
    ..add(DiagnosticsProperty('wallet', wallet))..add(DiagnosticsProperty('thisMonth', thisMonth));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserWalletModelResponse&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.thisMonth, thisMonth) || other.thisMonth == thisMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wallet,thisMonth);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'UserWalletModelResponse(wallet: $wallet, thisMonth: $thisMonth)';
}


}

/// @nodoc
abstract mixin class _$UserWalletModelResponseCopyWith<$Res> implements $UserWalletModelResponseCopyWith<$Res> {
  factory _$UserWalletModelResponseCopyWith(_UserWalletModelResponse value, $Res Function(_UserWalletModelResponse) _then) = __$UserWalletModelResponseCopyWithImpl;
@override @useResult
$Res call({
 WalletSummaryModel? wallet, WalletMonthModel? thisMonth
});


@override $WalletSummaryModelCopyWith<$Res>? get wallet;@override $WalletMonthModelCopyWith<$Res>? get thisMonth;

}
/// @nodoc
class __$UserWalletModelResponseCopyWithImpl<$Res>
    implements _$UserWalletModelResponseCopyWith<$Res> {
  __$UserWalletModelResponseCopyWithImpl(this._self, this._then);

  final _UserWalletModelResponse _self;
  final $Res Function(_UserWalletModelResponse) _then;

/// Create a copy of UserWalletModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wallet = freezed,Object? thisMonth = freezed,}) {
  return _then(_UserWalletModelResponse(
wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletSummaryModel?,thisMonth: freezed == thisMonth ? _self.thisMonth : thisMonth // ignore: cast_nullable_to_non_nullable
as WalletMonthModel?,
  ));
}

/// Create a copy of UserWalletModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletSummaryModelCopyWith<$Res>? get wallet {
    if (_self.wallet == null) {
    return null;
  }

  return $WalletSummaryModelCopyWith<$Res>(_self.wallet!, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}/// Create a copy of UserWalletModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletMonthModelCopyWith<$Res>? get thisMonth {
    if (_self.thisMonth == null) {
    return null;
  }

  return $WalletMonthModelCopyWith<$Res>(_self.thisMonth!, (value) {
    return _then(_self.copyWith(thisMonth: value));
  });
}
}


/// @nodoc
mixin _$WalletSummaryModel implements DiagnosticableTreeMixin {

@AsString() String? get availableBalance;@AsString() String? get salary;@AsString() String? get overTime;/// Bonus; the backend names it `bounce`.
@AsString() String? get bounce;@AsString() String? get totalDeduction;@AsString() String? get createdAt;
/// Create a copy of WalletSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletSummaryModelCopyWith<WalletSummaryModel> get copyWith => _$WalletSummaryModelCopyWithImpl<WalletSummaryModel>(this as WalletSummaryModel, _$identity);

  /// Serializes this WalletSummaryModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as WalletSummaryModel;
  properties
    ..add(DiagnosticsProperty('type', 'WalletSummaryModel'))
    ..add(DiagnosticsProperty('availableBalance', _this.availableBalance))..add(DiagnosticsProperty('salary', _this.salary))..add(DiagnosticsProperty('overTime', _this.overTime))..add(DiagnosticsProperty('bounce', _this.bounce))..add(DiagnosticsProperty('totalDeduction', _this.totalDeduction))..add(DiagnosticsProperty('createdAt', _this.createdAt));
}

@override
bool operator ==(Object other) {
  final _this = this as WalletSummaryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletSummaryModel&&(identical(other.availableBalance, _this.availableBalance) || other.availableBalance == _this.availableBalance)&&(identical(other.salary, _this.salary) || other.salary == _this.salary)&&(identical(other.overTime, _this.overTime) || other.overTime == _this.overTime)&&(identical(other.bounce, _this.bounce) || other.bounce == _this.bounce)&&(identical(other.totalDeduction, _this.totalDeduction) || other.totalDeduction == _this.totalDeduction)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WalletSummaryModel;
  return Object.hash(runtimeType,_this.availableBalance,_this.salary,_this.overTime,_this.bounce,_this.totalDeduction,_this.createdAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as WalletSummaryModel;
  return 'WalletSummaryModel(availableBalance: ${_this.availableBalance}, salary: ${_this.salary}, overTime: ${_this.overTime}, bounce: ${_this.bounce}, totalDeduction: ${_this.totalDeduction}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $WalletSummaryModelCopyWith<$Res>  {
  factory $WalletSummaryModelCopyWith(WalletSummaryModel value, $Res Function(WalletSummaryModel) _then) = _$WalletSummaryModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? availableBalance,@AsString() String? salary,@AsString() String? overTime,@AsString() String? bounce,@AsString() String? totalDeduction,@AsString() String? createdAt
});




}
/// @nodoc
class _$WalletSummaryModelCopyWithImpl<$Res>
    implements $WalletSummaryModelCopyWith<$Res> {
  _$WalletSummaryModelCopyWithImpl(this._self, this._then);

  final WalletSummaryModel _self;
  final $Res Function(WalletSummaryModel) _then;

/// Create a copy of WalletSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? availableBalance = freezed,Object? salary = freezed,Object? overTime = freezed,Object? bounce = freezed,Object? totalDeduction = freezed,Object? createdAt = freezed,}) {
  return _then(WalletSummaryModel(
availableBalance: freezed == availableBalance ? _self.availableBalance : availableBalance // ignore: cast_nullable_to_non_nullable
as String?,salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,overTime: freezed == overTime ? _self.overTime : overTime // ignore: cast_nullable_to_non_nullable
as String?,bounce: freezed == bounce ? _self.bounce : bounce // ignore: cast_nullable_to_non_nullable
as String?,totalDeduction: freezed == totalDeduction ? _self.totalDeduction : totalDeduction // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WalletSummaryModel].
extension WalletSummaryModelPatterns on WalletSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _WalletSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _WalletSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? availableBalance, @AsString()  String? salary, @AsString()  String? overTime, @AsString()  String? bounce, @AsString()  String? totalDeduction, @AsString()  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletSummaryModel() when $default != null:
return $default(_that.availableBalance,_that.salary,_that.overTime,_that.bounce,_that.totalDeduction,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? availableBalance, @AsString()  String? salary, @AsString()  String? overTime, @AsString()  String? bounce, @AsString()  String? totalDeduction, @AsString()  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _WalletSummaryModel():
return $default(_that.availableBalance,_that.salary,_that.overTime,_that.bounce,_that.totalDeduction,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? availableBalance, @AsString()  String? salary, @AsString()  String? overTime, @AsString()  String? bounce, @AsString()  String? totalDeduction, @AsString()  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _WalletSummaryModel() when $default != null:
return $default(_that.availableBalance,_that.salary,_that.overTime,_that.bounce,_that.totalDeduction,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WalletSummaryModel with DiagnosticableTreeMixin implements WalletSummaryModel {
  const _WalletSummaryModel({@AsString() this.availableBalance, @AsString() this.salary, @AsString() this.overTime, @AsString() this.bounce, @AsString() this.totalDeduction, @AsString() this.createdAt});
  factory _WalletSummaryModel.fromJson(Map<String, dynamic> json) => _$WalletSummaryModelFromJson(json);

@override@AsString() final  String? availableBalance;
@override@AsString() final  String? salary;
@override@AsString() final  String? overTime;
/// Bonus; the backend names it `bounce`.
@override@AsString() final  String? bounce;
@override@AsString() final  String? totalDeduction;
@override@AsString() final  String? createdAt;

/// Create a copy of WalletSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletSummaryModelCopyWith<_WalletSummaryModel> get copyWith => __$WalletSummaryModelCopyWithImpl<_WalletSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalletSummaryModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WalletSummaryModel'))
    ..add(DiagnosticsProperty('availableBalance', availableBalance))..add(DiagnosticsProperty('salary', salary))..add(DiagnosticsProperty('overTime', overTime))..add(DiagnosticsProperty('bounce', bounce))..add(DiagnosticsProperty('totalDeduction', totalDeduction))..add(DiagnosticsProperty('createdAt', createdAt));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletSummaryModel&&(identical(other.availableBalance, availableBalance) || other.availableBalance == availableBalance)&&(identical(other.salary, salary) || other.salary == salary)&&(identical(other.overTime, overTime) || other.overTime == overTime)&&(identical(other.bounce, bounce) || other.bounce == bounce)&&(identical(other.totalDeduction, totalDeduction) || other.totalDeduction == totalDeduction)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,availableBalance,salary,overTime,bounce,totalDeduction,createdAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WalletSummaryModel(availableBalance: $availableBalance, salary: $salary, overTime: $overTime, bounce: $bounce, totalDeduction: $totalDeduction, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$WalletSummaryModelCopyWith<$Res> implements $WalletSummaryModelCopyWith<$Res> {
  factory _$WalletSummaryModelCopyWith(_WalletSummaryModel value, $Res Function(_WalletSummaryModel) _then) = __$WalletSummaryModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? availableBalance,@AsString() String? salary,@AsString() String? overTime,@AsString() String? bounce,@AsString() String? totalDeduction,@AsString() String? createdAt
});




}
/// @nodoc
class __$WalletSummaryModelCopyWithImpl<$Res>
    implements _$WalletSummaryModelCopyWith<$Res> {
  __$WalletSummaryModelCopyWithImpl(this._self, this._then);

  final _WalletSummaryModel _self;
  final $Res Function(_WalletSummaryModel) _then;

/// Create a copy of WalletSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? availableBalance = freezed,Object? salary = freezed,Object? overTime = freezed,Object? bounce = freezed,Object? totalDeduction = freezed,Object? createdAt = freezed,}) {
  return _then(_WalletSummaryModel(
availableBalance: freezed == availableBalance ? _self.availableBalance : availableBalance // ignore: cast_nullable_to_non_nullable
as String?,salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,overTime: freezed == overTime ? _self.overTime : overTime // ignore: cast_nullable_to_non_nullable
as String?,bounce: freezed == bounce ? _self.bounce : bounce // ignore: cast_nullable_to_non_nullable
as String?,totalDeduction: freezed == totalDeduction ? _self.totalDeduction : totalDeduction // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WalletMonthModel implements DiagnosticableTreeMixin {

@AsString() String? get totalEarnings;@AsString() String? get totalDeduction;@AsString() String? get overTimeHours;@AsString() String? get payroleDate;@AsString() String? get createdAt;
/// Create a copy of WalletMonthModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletMonthModelCopyWith<WalletMonthModel> get copyWith => _$WalletMonthModelCopyWithImpl<WalletMonthModel>(this as WalletMonthModel, _$identity);

  /// Serializes this WalletMonthModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as WalletMonthModel;
  properties
    ..add(DiagnosticsProperty('type', 'WalletMonthModel'))
    ..add(DiagnosticsProperty('totalEarnings', _this.totalEarnings))..add(DiagnosticsProperty('totalDeduction', _this.totalDeduction))..add(DiagnosticsProperty('overTimeHours', _this.overTimeHours))..add(DiagnosticsProperty('payroleDate', _this.payroleDate))..add(DiagnosticsProperty('createdAt', _this.createdAt));
}

@override
bool operator ==(Object other) {
  final _this = this as WalletMonthModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletMonthModel&&(identical(other.totalEarnings, _this.totalEarnings) || other.totalEarnings == _this.totalEarnings)&&(identical(other.totalDeduction, _this.totalDeduction) || other.totalDeduction == _this.totalDeduction)&&(identical(other.overTimeHours, _this.overTimeHours) || other.overTimeHours == _this.overTimeHours)&&(identical(other.payroleDate, _this.payroleDate) || other.payroleDate == _this.payroleDate)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WalletMonthModel;
  return Object.hash(runtimeType,_this.totalEarnings,_this.totalDeduction,_this.overTimeHours,_this.payroleDate,_this.createdAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as WalletMonthModel;
  return 'WalletMonthModel(totalEarnings: ${_this.totalEarnings}, totalDeduction: ${_this.totalDeduction}, overTimeHours: ${_this.overTimeHours}, payroleDate: ${_this.payroleDate}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $WalletMonthModelCopyWith<$Res>  {
  factory $WalletMonthModelCopyWith(WalletMonthModel value, $Res Function(WalletMonthModel) _then) = _$WalletMonthModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? totalEarnings,@AsString() String? totalDeduction,@AsString() String? overTimeHours,@AsString() String? payroleDate,@AsString() String? createdAt
});




}
/// @nodoc
class _$WalletMonthModelCopyWithImpl<$Res>
    implements $WalletMonthModelCopyWith<$Res> {
  _$WalletMonthModelCopyWithImpl(this._self, this._then);

  final WalletMonthModel _self;
  final $Res Function(WalletMonthModel) _then;

/// Create a copy of WalletMonthModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalEarnings = freezed,Object? totalDeduction = freezed,Object? overTimeHours = freezed,Object? payroleDate = freezed,Object? createdAt = freezed,}) {
  return _then(WalletMonthModel(
totalEarnings: freezed == totalEarnings ? _self.totalEarnings : totalEarnings // ignore: cast_nullable_to_non_nullable
as String?,totalDeduction: freezed == totalDeduction ? _self.totalDeduction : totalDeduction // ignore: cast_nullable_to_non_nullable
as String?,overTimeHours: freezed == overTimeHours ? _self.overTimeHours : overTimeHours // ignore: cast_nullable_to_non_nullable
as String?,payroleDate: freezed == payroleDate ? _self.payroleDate : payroleDate // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WalletMonthModel].
extension WalletMonthModelPatterns on WalletMonthModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletMonthModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletMonthModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletMonthModel value)  $default,){
final _that = this;
switch (_that) {
case _WalletMonthModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletMonthModel value)?  $default,){
final _that = this;
switch (_that) {
case _WalletMonthModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? totalEarnings, @AsString()  String? totalDeduction, @AsString()  String? overTimeHours, @AsString()  String? payroleDate, @AsString()  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletMonthModel() when $default != null:
return $default(_that.totalEarnings,_that.totalDeduction,_that.overTimeHours,_that.payroleDate,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? totalEarnings, @AsString()  String? totalDeduction, @AsString()  String? overTimeHours, @AsString()  String? payroleDate, @AsString()  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _WalletMonthModel():
return $default(_that.totalEarnings,_that.totalDeduction,_that.overTimeHours,_that.payroleDate,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? totalEarnings, @AsString()  String? totalDeduction, @AsString()  String? overTimeHours, @AsString()  String? payroleDate, @AsString()  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _WalletMonthModel() when $default != null:
return $default(_that.totalEarnings,_that.totalDeduction,_that.overTimeHours,_that.payroleDate,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WalletMonthModel with DiagnosticableTreeMixin implements WalletMonthModel {
  const _WalletMonthModel({@AsString() this.totalEarnings, @AsString() this.totalDeduction, @AsString() this.overTimeHours, @AsString() this.payroleDate, @AsString() this.createdAt});
  factory _WalletMonthModel.fromJson(Map<String, dynamic> json) => _$WalletMonthModelFromJson(json);

@override@AsString() final  String? totalEarnings;
@override@AsString() final  String? totalDeduction;
@override@AsString() final  String? overTimeHours;
@override@AsString() final  String? payroleDate;
@override@AsString() final  String? createdAt;

/// Create a copy of WalletMonthModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletMonthModelCopyWith<_WalletMonthModel> get copyWith => __$WalletMonthModelCopyWithImpl<_WalletMonthModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalletMonthModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WalletMonthModel'))
    ..add(DiagnosticsProperty('totalEarnings', totalEarnings))..add(DiagnosticsProperty('totalDeduction', totalDeduction))..add(DiagnosticsProperty('overTimeHours', overTimeHours))..add(DiagnosticsProperty('payroleDate', payroleDate))..add(DiagnosticsProperty('createdAt', createdAt));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletMonthModel&&(identical(other.totalEarnings, totalEarnings) || other.totalEarnings == totalEarnings)&&(identical(other.totalDeduction, totalDeduction) || other.totalDeduction == totalDeduction)&&(identical(other.overTimeHours, overTimeHours) || other.overTimeHours == overTimeHours)&&(identical(other.payroleDate, payroleDate) || other.payroleDate == payroleDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalEarnings,totalDeduction,overTimeHours,payroleDate,createdAt);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WalletMonthModel(totalEarnings: $totalEarnings, totalDeduction: $totalDeduction, overTimeHours: $overTimeHours, payroleDate: $payroleDate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$WalletMonthModelCopyWith<$Res> implements $WalletMonthModelCopyWith<$Res> {
  factory _$WalletMonthModelCopyWith(_WalletMonthModel value, $Res Function(_WalletMonthModel) _then) = __$WalletMonthModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? totalEarnings,@AsString() String? totalDeduction,@AsString() String? overTimeHours,@AsString() String? payroleDate,@AsString() String? createdAt
});




}
/// @nodoc
class __$WalletMonthModelCopyWithImpl<$Res>
    implements _$WalletMonthModelCopyWith<$Res> {
  __$WalletMonthModelCopyWithImpl(this._self, this._then);

  final _WalletMonthModel _self;
  final $Res Function(_WalletMonthModel) _then;

/// Create a copy of WalletMonthModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalEarnings = freezed,Object? totalDeduction = freezed,Object? overTimeHours = freezed,Object? payroleDate = freezed,Object? createdAt = freezed,}) {
  return _then(_WalletMonthModel(
totalEarnings: freezed == totalEarnings ? _self.totalEarnings : totalEarnings // ignore: cast_nullable_to_non_nullable
as String?,totalDeduction: freezed == totalDeduction ? _self.totalDeduction : totalDeduction // ignore: cast_nullable_to_non_nullable
as String?,overTimeHours: freezed == overTimeHours ? _self.overTimeHours : overTimeHours // ignore: cast_nullable_to_non_nullable
as String?,payroleDate: freezed == payroleDate ? _self.payroleDate : payroleDate // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
