// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vacations_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VacationsModelResponse implements DiagnosticableTreeMixin {

@AsBool() bool? get hasRead;@AsBool() bool? get mustAcknowledge;@AsString() String? get message; VacationPolicyModel? get instructions; List<VacationTypeModel> get types; List<VacationRequestModel> get data;
/// Create a copy of VacationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationsModelResponseCopyWith<VacationsModelResponse> get copyWith => _$VacationsModelResponseCopyWithImpl<VacationsModelResponse>(this as VacationsModelResponse, _$identity);

  /// Serializes this VacationsModelResponse to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as VacationsModelResponse;
  properties
    ..add(DiagnosticsProperty('type', 'VacationsModelResponse'))
    ..add(DiagnosticsProperty('hasRead', _this.hasRead))..add(DiagnosticsProperty('mustAcknowledge', _this.mustAcknowledge))..add(DiagnosticsProperty('message', _this.message))..add(DiagnosticsProperty('instructions', _this.instructions))..add(DiagnosticsProperty('types', _this.types))..add(DiagnosticsProperty('data', _this.data));
}

@override
bool operator ==(Object other) {
  final _this = this as VacationsModelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationsModelResponse&&(identical(other.hasRead, _this.hasRead) || other.hasRead == _this.hasRead)&&(identical(other.mustAcknowledge, _this.mustAcknowledge) || other.mustAcknowledge == _this.mustAcknowledge)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.instructions, _this.instructions) || other.instructions == _this.instructions)&&const DeepCollectionEquality().equals(other.types, _this.types)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VacationsModelResponse;
  return Object.hash(runtimeType,_this.hasRead,_this.mustAcknowledge,_this.message,_this.instructions,const DeepCollectionEquality().hash(_this.types),const DeepCollectionEquality().hash(_this.data));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as VacationsModelResponse;
  return 'VacationsModelResponse(hasRead: ${_this.hasRead}, mustAcknowledge: ${_this.mustAcknowledge}, message: ${_this.message}, instructions: ${_this.instructions}, types: ${_this.types}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $VacationsModelResponseCopyWith<$Res>  {
  factory $VacationsModelResponseCopyWith(VacationsModelResponse value, $Res Function(VacationsModelResponse) _then) = _$VacationsModelResponseCopyWithImpl;
@useResult
$Res call({
@AsBool() bool? hasRead,@AsBool() bool? mustAcknowledge,@AsString() String? message, VacationPolicyModel? instructions, List<VacationTypeModel> types, List<VacationRequestModel> data
});


$VacationPolicyModelCopyWith<$Res>? get instructions;

}
/// @nodoc
class _$VacationsModelResponseCopyWithImpl<$Res>
    implements $VacationsModelResponseCopyWith<$Res> {
  _$VacationsModelResponseCopyWithImpl(this._self, this._then);

  final VacationsModelResponse _self;
  final $Res Function(VacationsModelResponse) _then;

/// Create a copy of VacationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hasRead = freezed,Object? mustAcknowledge = freezed,Object? message = freezed,Object? instructions = freezed,Object? types = null,Object? data = null,}) {
  return _then(VacationsModelResponse(
hasRead: freezed == hasRead ? _self.hasRead : hasRead // ignore: cast_nullable_to_non_nullable
as bool?,mustAcknowledge: freezed == mustAcknowledge ? _self.mustAcknowledge : mustAcknowledge // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as VacationPolicyModel?,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<VacationTypeModel>,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<VacationRequestModel>,
  ));
}
/// Create a copy of VacationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VacationPolicyModelCopyWith<$Res>? get instructions {
    if (_self.instructions == null) {
    return null;
  }

  return $VacationPolicyModelCopyWith<$Res>(_self.instructions!, (value) {
    return _then(_self.copyWith(instructions: value));
  });
}
}


/// Adds pattern-matching-related methods to [VacationsModelResponse].
extension VacationsModelResponsePatterns on VacationsModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VacationsModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VacationsModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VacationsModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _VacationsModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VacationsModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _VacationsModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsBool()  bool? hasRead, @AsBool()  bool? mustAcknowledge, @AsString()  String? message,  VacationPolicyModel? instructions,  List<VacationTypeModel> types,  List<VacationRequestModel> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VacationsModelResponse() when $default != null:
return $default(_that.hasRead,_that.mustAcknowledge,_that.message,_that.instructions,_that.types,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsBool()  bool? hasRead, @AsBool()  bool? mustAcknowledge, @AsString()  String? message,  VacationPolicyModel? instructions,  List<VacationTypeModel> types,  List<VacationRequestModel> data)  $default,) {final _that = this;
switch (_that) {
case _VacationsModelResponse():
return $default(_that.hasRead,_that.mustAcknowledge,_that.message,_that.instructions,_that.types,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsBool()  bool? hasRead, @AsBool()  bool? mustAcknowledge, @AsString()  String? message,  VacationPolicyModel? instructions,  List<VacationTypeModel> types,  List<VacationRequestModel> data)?  $default,) {final _that = this;
switch (_that) {
case _VacationsModelResponse() when $default != null:
return $default(_that.hasRead,_that.mustAcknowledge,_that.message,_that.instructions,_that.types,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VacationsModelResponse extends VacationsModelResponse with DiagnosticableTreeMixin {
  const _VacationsModelResponse({@AsBool() this.hasRead, @AsBool() this.mustAcknowledge, @AsString() this.message, this.instructions,  List<VacationTypeModel> types = const <VacationTypeModel>[],  List<VacationRequestModel> data = const <VacationRequestModel>[]}): _types = types,_data = data,super._();
  factory _VacationsModelResponse.fromJson(Map<String, dynamic> json) => _$VacationsModelResponseFromJson(json);

@override@AsBool() final  bool? hasRead;
@override@AsBool() final  bool? mustAcknowledge;
@override@AsString() final  String? message;
@override final  VacationPolicyModel? instructions;
 final  List<VacationTypeModel> _types;
@override@JsonKey() List<VacationTypeModel> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

 final  List<VacationRequestModel> _data;
@override@JsonKey() List<VacationRequestModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of VacationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VacationsModelResponseCopyWith<_VacationsModelResponse> get copyWith => __$VacationsModelResponseCopyWithImpl<_VacationsModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VacationsModelResponseToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationsModelResponse'))
    ..add(DiagnosticsProperty('hasRead', hasRead))..add(DiagnosticsProperty('mustAcknowledge', mustAcknowledge))..add(DiagnosticsProperty('message', message))..add(DiagnosticsProperty('instructions', instructions))..add(DiagnosticsProperty('types', types))..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VacationsModelResponse&&(identical(other.hasRead, hasRead) || other.hasRead == hasRead)&&(identical(other.mustAcknowledge, mustAcknowledge) || other.mustAcknowledge == mustAcknowledge)&&(identical(other.message, message) || other.message == message)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&const DeepCollectionEquality().equals(other.types, _types)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hasRead,mustAcknowledge,message,instructions,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_data));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationsModelResponse(hasRead: $hasRead, mustAcknowledge: $mustAcknowledge, message: $message, instructions: $instructions, types: $types, data: $data)';
}


}

/// @nodoc
abstract mixin class _$VacationsModelResponseCopyWith<$Res> implements $VacationsModelResponseCopyWith<$Res> {
  factory _$VacationsModelResponseCopyWith(_VacationsModelResponse value, $Res Function(_VacationsModelResponse) _then) = __$VacationsModelResponseCopyWithImpl;
@override @useResult
$Res call({
@AsBool() bool? hasRead,@AsBool() bool? mustAcknowledge,@AsString() String? message, VacationPolicyModel? instructions, List<VacationTypeModel> types, List<VacationRequestModel> data
});


@override $VacationPolicyModelCopyWith<$Res>? get instructions;

}
/// @nodoc
class __$VacationsModelResponseCopyWithImpl<$Res>
    implements _$VacationsModelResponseCopyWith<$Res> {
  __$VacationsModelResponseCopyWithImpl(this._self, this._then);

  final _VacationsModelResponse _self;
  final $Res Function(_VacationsModelResponse) _then;

/// Create a copy of VacationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hasRead = freezed,Object? mustAcknowledge = freezed,Object? message = freezed,Object? instructions = freezed,Object? types = null,Object? data = null,}) {
  return _then(_VacationsModelResponse(
hasRead: freezed == hasRead ? _self.hasRead : hasRead // ignore: cast_nullable_to_non_nullable
as bool?,mustAcknowledge: freezed == mustAcknowledge ? _self.mustAcknowledge : mustAcknowledge // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as VacationPolicyModel?,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<VacationTypeModel>,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<VacationRequestModel>,
  ));
}

/// Create a copy of VacationsModelResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VacationPolicyModelCopyWith<$Res>? get instructions {
    if (_self.instructions == null) {
    return null;
  }

  return $VacationPolicyModelCopyWith<$Res>(_self.instructions!, (value) {
    return _then(_self.copyWith(instructions: value));
  });
}
}


/// @nodoc
mixin _$VacationPolicyModel implements DiagnosticableTreeMixin {

@AsString() String? get version;@AsString() String? get title;@AsString() String? get content;
/// Create a copy of VacationPolicyModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationPolicyModelCopyWith<VacationPolicyModel> get copyWith => _$VacationPolicyModelCopyWithImpl<VacationPolicyModel>(this as VacationPolicyModel, _$identity);

  /// Serializes this VacationPolicyModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as VacationPolicyModel;
  properties
    ..add(DiagnosticsProperty('type', 'VacationPolicyModel'))
    ..add(DiagnosticsProperty('version', _this.version))..add(DiagnosticsProperty('title', _this.title))..add(DiagnosticsProperty('content', _this.content));
}

@override
bool operator ==(Object other) {
  final _this = this as VacationPolicyModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationPolicyModel&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VacationPolicyModel;
  return Object.hash(runtimeType,_this.version,_this.title,_this.content);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as VacationPolicyModel;
  return 'VacationPolicyModel(version: ${_this.version}, title: ${_this.title}, content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $VacationPolicyModelCopyWith<$Res>  {
  factory $VacationPolicyModelCopyWith(VacationPolicyModel value, $Res Function(VacationPolicyModel) _then) = _$VacationPolicyModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? version,@AsString() String? title,@AsString() String? content
});




}
/// @nodoc
class _$VacationPolicyModelCopyWithImpl<$Res>
    implements $VacationPolicyModelCopyWith<$Res> {
  _$VacationPolicyModelCopyWithImpl(this._self, this._then);

  final VacationPolicyModel _self;
  final $Res Function(VacationPolicyModel) _then;

/// Create a copy of VacationPolicyModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = freezed,Object? title = freezed,Object? content = freezed,}) {
  return _then(VacationPolicyModel(
version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VacationPolicyModel].
extension VacationPolicyModelPatterns on VacationPolicyModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VacationPolicyModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VacationPolicyModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VacationPolicyModel value)  $default,){
final _that = this;
switch (_that) {
case _VacationPolicyModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VacationPolicyModel value)?  $default,){
final _that = this;
switch (_that) {
case _VacationPolicyModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? version, @AsString()  String? title, @AsString()  String? content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VacationPolicyModel() when $default != null:
return $default(_that.version,_that.title,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? version, @AsString()  String? title, @AsString()  String? content)  $default,) {final _that = this;
switch (_that) {
case _VacationPolicyModel():
return $default(_that.version,_that.title,_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? version, @AsString()  String? title, @AsString()  String? content)?  $default,) {final _that = this;
switch (_that) {
case _VacationPolicyModel() when $default != null:
return $default(_that.version,_that.title,_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VacationPolicyModel with DiagnosticableTreeMixin implements VacationPolicyModel {
  const _VacationPolicyModel({@AsString() this.version, @AsString() this.title, @AsString() this.content});
  factory _VacationPolicyModel.fromJson(Map<String, dynamic> json) => _$VacationPolicyModelFromJson(json);

@override@AsString() final  String? version;
@override@AsString() final  String? title;
@override@AsString() final  String? content;

/// Create a copy of VacationPolicyModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VacationPolicyModelCopyWith<_VacationPolicyModel> get copyWith => __$VacationPolicyModelCopyWithImpl<_VacationPolicyModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VacationPolicyModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationPolicyModel'))
    ..add(DiagnosticsProperty('version', version))..add(DiagnosticsProperty('title', title))..add(DiagnosticsProperty('content', content));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VacationPolicyModel&&(identical(other.version, version) || other.version == version)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,version,title,content);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationPolicyModel(version: $version, title: $title, content: $content)';
}


}

/// @nodoc
abstract mixin class _$VacationPolicyModelCopyWith<$Res> implements $VacationPolicyModelCopyWith<$Res> {
  factory _$VacationPolicyModelCopyWith(_VacationPolicyModel value, $Res Function(_VacationPolicyModel) _then) = __$VacationPolicyModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? version,@AsString() String? title,@AsString() String? content
});




}
/// @nodoc
class __$VacationPolicyModelCopyWithImpl<$Res>
    implements _$VacationPolicyModelCopyWith<$Res> {
  __$VacationPolicyModelCopyWithImpl(this._self, this._then);

  final _VacationPolicyModel _self;
  final $Res Function(_VacationPolicyModel) _then;

/// Create a copy of VacationPolicyModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = freezed,Object? title = freezed,Object? content = freezed,}) {
  return _then(_VacationPolicyModel(
version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$VacationTypeModel implements DiagnosticableTreeMixin {

/// Sent as `type`: Permission, Home, Emergency, Sick or Regular.
@AsString() String? get value;@AsString() String? get label;@AsString() String? get form;@JsonKey(fromJson: stringListFromJson) List<String> get fields;@AsBool() bool? get deductsBalance;/// `hours` for permissions, otherwise days.
@AsString() String? get unit;@AsString() String? get monthlyHoursLimit;
/// Create a copy of VacationTypeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationTypeModelCopyWith<VacationTypeModel> get copyWith => _$VacationTypeModelCopyWithImpl<VacationTypeModel>(this as VacationTypeModel, _$identity);

  /// Serializes this VacationTypeModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as VacationTypeModel;
  properties
    ..add(DiagnosticsProperty('type', 'VacationTypeModel'))
    ..add(DiagnosticsProperty('value', _this.value))..add(DiagnosticsProperty('label', _this.label))..add(DiagnosticsProperty('form', _this.form))..add(DiagnosticsProperty('fields', _this.fields))..add(DiagnosticsProperty('deductsBalance', _this.deductsBalance))..add(DiagnosticsProperty('unit', _this.unit))..add(DiagnosticsProperty('monthlyHoursLimit', _this.monthlyHoursLimit));
}

@override
bool operator ==(Object other) {
  final _this = this as VacationTypeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationTypeModel&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.form, _this.form) || other.form == _this.form)&&const DeepCollectionEquality().equals(other.fields, _this.fields)&&(identical(other.deductsBalance, _this.deductsBalance) || other.deductsBalance == _this.deductsBalance)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.monthlyHoursLimit, _this.monthlyHoursLimit) || other.monthlyHoursLimit == _this.monthlyHoursLimit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VacationTypeModel;
  return Object.hash(runtimeType,_this.value,_this.label,_this.form,const DeepCollectionEquality().hash(_this.fields),_this.deductsBalance,_this.unit,_this.monthlyHoursLimit);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as VacationTypeModel;
  return 'VacationTypeModel(value: ${_this.value}, label: ${_this.label}, form: ${_this.form}, fields: ${_this.fields}, deductsBalance: ${_this.deductsBalance}, unit: ${_this.unit}, monthlyHoursLimit: ${_this.monthlyHoursLimit})';
}


}

/// @nodoc
abstract mixin class $VacationTypeModelCopyWith<$Res>  {
  factory $VacationTypeModelCopyWith(VacationTypeModel value, $Res Function(VacationTypeModel) _then) = _$VacationTypeModelCopyWithImpl;
@useResult
$Res call({
@AsString() String? value,@AsString() String? label,@AsString() String? form,@JsonKey(fromJson: stringListFromJson) List<String> fields,@AsBool() bool? deductsBalance,@AsString() String? unit,@AsString() String? monthlyHoursLimit
});




}
/// @nodoc
class _$VacationTypeModelCopyWithImpl<$Res>
    implements $VacationTypeModelCopyWith<$Res> {
  _$VacationTypeModelCopyWithImpl(this._self, this._then);

  final VacationTypeModel _self;
  final $Res Function(VacationTypeModel) _then;

/// Create a copy of VacationTypeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? label = freezed,Object? form = freezed,Object? fields = null,Object? deductsBalance = freezed,Object? unit = freezed,Object? monthlyHoursLimit = freezed,}) {
  return _then(VacationTypeModel(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,form: freezed == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as String?,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<String>,deductsBalance: freezed == deductsBalance ? _self.deductsBalance : deductsBalance // ignore: cast_nullable_to_non_nullable
as bool?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,monthlyHoursLimit: freezed == monthlyHoursLimit ? _self.monthlyHoursLimit : monthlyHoursLimit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VacationTypeModel].
extension VacationTypeModelPatterns on VacationTypeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VacationTypeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VacationTypeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VacationTypeModel value)  $default,){
final _that = this;
switch (_that) {
case _VacationTypeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VacationTypeModel value)?  $default,){
final _that = this;
switch (_that) {
case _VacationTypeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsString()  String? value, @AsString()  String? label, @AsString()  String? form, @JsonKey(fromJson: stringListFromJson)  List<String> fields, @AsBool()  bool? deductsBalance, @AsString()  String? unit, @AsString()  String? monthlyHoursLimit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VacationTypeModel() when $default != null:
return $default(_that.value,_that.label,_that.form,_that.fields,_that.deductsBalance,_that.unit,_that.monthlyHoursLimit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsString()  String? value, @AsString()  String? label, @AsString()  String? form, @JsonKey(fromJson: stringListFromJson)  List<String> fields, @AsBool()  bool? deductsBalance, @AsString()  String? unit, @AsString()  String? monthlyHoursLimit)  $default,) {final _that = this;
switch (_that) {
case _VacationTypeModel():
return $default(_that.value,_that.label,_that.form,_that.fields,_that.deductsBalance,_that.unit,_that.monthlyHoursLimit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsString()  String? value, @AsString()  String? label, @AsString()  String? form, @JsonKey(fromJson: stringListFromJson)  List<String> fields, @AsBool()  bool? deductsBalance, @AsString()  String? unit, @AsString()  String? monthlyHoursLimit)?  $default,) {final _that = this;
switch (_that) {
case _VacationTypeModel() when $default != null:
return $default(_that.value,_that.label,_that.form,_that.fields,_that.deductsBalance,_that.unit,_that.monthlyHoursLimit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VacationTypeModel extends VacationTypeModel with DiagnosticableTreeMixin {
  const _VacationTypeModel({@AsString() this.value, @AsString() this.label, @AsString() this.form, @JsonKey(fromJson: stringListFromJson)  List<String> fields = const <String>[], @AsBool() this.deductsBalance, @AsString() this.unit, @AsString() this.monthlyHoursLimit}): _fields = fields,super._();
  factory _VacationTypeModel.fromJson(Map<String, dynamic> json) => _$VacationTypeModelFromJson(json);

/// Sent as `type`: Permission, Home, Emergency, Sick or Regular.
@override@AsString() final  String? value;
@override@AsString() final  String? label;
@override@AsString() final  String? form;
 final  List<String> _fields;
@override@JsonKey(fromJson: stringListFromJson) List<String> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}

@override@AsBool() final  bool? deductsBalance;
/// `hours` for permissions, otherwise days.
@override@AsString() final  String? unit;
@override@AsString() final  String? monthlyHoursLimit;

/// Create a copy of VacationTypeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VacationTypeModelCopyWith<_VacationTypeModel> get copyWith => __$VacationTypeModelCopyWithImpl<_VacationTypeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VacationTypeModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationTypeModel'))
    ..add(DiagnosticsProperty('value', value))..add(DiagnosticsProperty('label', label))..add(DiagnosticsProperty('form', form))..add(DiagnosticsProperty('fields', fields))..add(DiagnosticsProperty('deductsBalance', deductsBalance))..add(DiagnosticsProperty('unit', unit))..add(DiagnosticsProperty('monthlyHoursLimit', monthlyHoursLimit));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VacationTypeModel&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label)&&(identical(other.form, form) || other.form == form)&&const DeepCollectionEquality().equals(other.fields, _fields)&&(identical(other.deductsBalance, deductsBalance) || other.deductsBalance == deductsBalance)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.monthlyHoursLimit, monthlyHoursLimit) || other.monthlyHoursLimit == monthlyHoursLimit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,label,form,const DeepCollectionEquality().hash(_fields),deductsBalance,unit,monthlyHoursLimit);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationTypeModel(value: $value, label: $label, form: $form, fields: $fields, deductsBalance: $deductsBalance, unit: $unit, monthlyHoursLimit: $monthlyHoursLimit)';
}


}

/// @nodoc
abstract mixin class _$VacationTypeModelCopyWith<$Res> implements $VacationTypeModelCopyWith<$Res> {
  factory _$VacationTypeModelCopyWith(_VacationTypeModel value, $Res Function(_VacationTypeModel) _then) = __$VacationTypeModelCopyWithImpl;
@override @useResult
$Res call({
@AsString() String? value,@AsString() String? label,@AsString() String? form,@JsonKey(fromJson: stringListFromJson) List<String> fields,@AsBool() bool? deductsBalance,@AsString() String? unit,@AsString() String? monthlyHoursLimit
});




}
/// @nodoc
class __$VacationTypeModelCopyWithImpl<$Res>
    implements _$VacationTypeModelCopyWith<$Res> {
  __$VacationTypeModelCopyWithImpl(this._self, this._then);

  final _VacationTypeModel _self;
  final $Res Function(_VacationTypeModel) _then;

/// Create a copy of VacationTypeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? label = freezed,Object? form = freezed,Object? fields = null,Object? deductsBalance = freezed,Object? unit = freezed,Object? monthlyHoursLimit = freezed,}) {
  return _then(_VacationTypeModel(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,form: freezed == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as String?,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<String>,deductsBalance: freezed == deductsBalance ? _self.deductsBalance : deductsBalance // ignore: cast_nullable_to_non_nullable
as bool?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,monthlyHoursLimit: freezed == monthlyHoursLimit ? _self.monthlyHoursLimit : monthlyHoursLimit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$VacationRequestModel implements DiagnosticableTreeMixin {

@AsInt() int? get id;@AsString() String? get userName;@AsString() String? get section;@AsString() String? get role;@AsString() String? get type;@AsString() String? get startDate;@AsString() String? get endDate;@AsString() String? get daysCount;@AsString() String? get hours;@AsString() String? get fromTime;@AsString() String? get toTime;/// "09:00 - 11:30" for permissions.
@AsString() String? get requests;@AsString() String? get note;@AsString() String? get userNote;@AsString() String? get adminNote;@AsString() String? get managerTime;@AsString() String? get status;@AsString() String? get vacationCounts;@AsString() String? get createdAt;
/// Create a copy of VacationRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VacationRequestModelCopyWith<VacationRequestModel> get copyWith => _$VacationRequestModelCopyWithImpl<VacationRequestModel>(this as VacationRequestModel, _$identity);

  /// Serializes this VacationRequestModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as VacationRequestModel;
  properties
    ..add(DiagnosticsProperty('type', 'VacationRequestModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('userName', _this.userName))..add(DiagnosticsProperty('section', _this.section))..add(DiagnosticsProperty('role', _this.role))..add(DiagnosticsProperty('type', _this.type))..add(DiagnosticsProperty('startDate', _this.startDate))..add(DiagnosticsProperty('endDate', _this.endDate))..add(DiagnosticsProperty('daysCount', _this.daysCount))..add(DiagnosticsProperty('hours', _this.hours))..add(DiagnosticsProperty('fromTime', _this.fromTime))..add(DiagnosticsProperty('toTime', _this.toTime))..add(DiagnosticsProperty('requests', _this.requests))..add(DiagnosticsProperty('note', _this.note))..add(DiagnosticsProperty('userNote', _this.userNote))..add(DiagnosticsProperty('adminNote', _this.adminNote))..add(DiagnosticsProperty('managerTime', _this.managerTime))..add(DiagnosticsProperty('status', _this.status))..add(DiagnosticsProperty('vacationCounts', _this.vacationCounts))..add(DiagnosticsProperty('createdAt', _this.createdAt));
}

@override
bool operator ==(Object other) {
  final _this = this as VacationRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VacationRequestModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.daysCount, _this.daysCount) || other.daysCount == _this.daysCount)&&(identical(other.hours, _this.hours) || other.hours == _this.hours)&&(identical(other.fromTime, _this.fromTime) || other.fromTime == _this.fromTime)&&(identical(other.toTime, _this.toTime) || other.toTime == _this.toTime)&&(identical(other.requests, _this.requests) || other.requests == _this.requests)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.userNote, _this.userNote) || other.userNote == _this.userNote)&&(identical(other.adminNote, _this.adminNote) || other.adminNote == _this.adminNote)&&(identical(other.managerTime, _this.managerTime) || other.managerTime == _this.managerTime)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.vacationCounts, _this.vacationCounts) || other.vacationCounts == _this.vacationCounts)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VacationRequestModel;
  return Object.hashAll([runtimeType,_this.id,_this.userName,_this.section,_this.role,_this.type,_this.startDate,_this.endDate,_this.daysCount,_this.hours,_this.fromTime,_this.toTime,_this.requests,_this.note,_this.userNote,_this.adminNote,_this.managerTime,_this.status,_this.vacationCounts,_this.createdAt]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as VacationRequestModel;
  return 'VacationRequestModel(id: ${_this.id}, userName: ${_this.userName}, section: ${_this.section}, role: ${_this.role}, type: ${_this.type}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, daysCount: ${_this.daysCount}, hours: ${_this.hours}, fromTime: ${_this.fromTime}, toTime: ${_this.toTime}, requests: ${_this.requests}, note: ${_this.note}, userNote: ${_this.userNote}, adminNote: ${_this.adminNote}, managerTime: ${_this.managerTime}, status: ${_this.status}, vacationCounts: ${_this.vacationCounts}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $VacationRequestModelCopyWith<$Res>  {
  factory $VacationRequestModelCopyWith(VacationRequestModel value, $Res Function(VacationRequestModel) _then) = _$VacationRequestModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id,@AsString() String? userName,@AsString() String? section,@AsString() String? role,@AsString() String? type,@AsString() String? startDate,@AsString() String? endDate,@AsString() String? daysCount,@AsString() String? hours,@AsString() String? fromTime,@AsString() String? toTime,@AsString() String? requests,@AsString() String? note,@AsString() String? userNote,@AsString() String? adminNote,@AsString() String? managerTime,@AsString() String? status,@AsString() String? vacationCounts,@AsString() String? createdAt
});




}
/// @nodoc
class _$VacationRequestModelCopyWithImpl<$Res>
    implements $VacationRequestModelCopyWith<$Res> {
  _$VacationRequestModelCopyWithImpl(this._self, this._then);

  final VacationRequestModel _self;
  final $Res Function(VacationRequestModel) _then;

/// Create a copy of VacationRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? userName = freezed,Object? section = freezed,Object? role = freezed,Object? type = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? daysCount = freezed,Object? hours = freezed,Object? fromTime = freezed,Object? toTime = freezed,Object? requests = freezed,Object? note = freezed,Object? userNote = freezed,Object? adminNote = freezed,Object? managerTime = freezed,Object? status = freezed,Object? vacationCounts = freezed,Object? createdAt = freezed,}) {
  return _then(VacationRequestModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,daysCount: freezed == daysCount ? _self.daysCount : daysCount // ignore: cast_nullable_to_non_nullable
as String?,hours: freezed == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as String?,fromTime: freezed == fromTime ? _self.fromTime : fromTime // ignore: cast_nullable_to_non_nullable
as String?,toTime: freezed == toTime ? _self.toTime : toTime // ignore: cast_nullable_to_non_nullable
as String?,requests: freezed == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,userNote: freezed == userNote ? _self.userNote : userNote // ignore: cast_nullable_to_non_nullable
as String?,adminNote: freezed == adminNote ? _self.adminNote : adminNote // ignore: cast_nullable_to_non_nullable
as String?,managerTime: freezed == managerTime ? _self.managerTime : managerTime // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,vacationCounts: freezed == vacationCounts ? _self.vacationCounts : vacationCounts // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VacationRequestModel].
extension VacationRequestModelPatterns on VacationRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VacationRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VacationRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VacationRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _VacationRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VacationRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _VacationRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? userName, @AsString()  String? section, @AsString()  String? role, @AsString()  String? type, @AsString()  String? startDate, @AsString()  String? endDate, @AsString()  String? daysCount, @AsString()  String? hours, @AsString()  String? fromTime, @AsString()  String? toTime, @AsString()  String? requests, @AsString()  String? note, @AsString()  String? userNote, @AsString()  String? adminNote, @AsString()  String? managerTime, @AsString()  String? status, @AsString()  String? vacationCounts, @AsString()  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VacationRequestModel() when $default != null:
return $default(_that.id,_that.userName,_that.section,_that.role,_that.type,_that.startDate,_that.endDate,_that.daysCount,_that.hours,_that.fromTime,_that.toTime,_that.requests,_that.note,_that.userNote,_that.adminNote,_that.managerTime,_that.status,_that.vacationCounts,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? userName, @AsString()  String? section, @AsString()  String? role, @AsString()  String? type, @AsString()  String? startDate, @AsString()  String? endDate, @AsString()  String? daysCount, @AsString()  String? hours, @AsString()  String? fromTime, @AsString()  String? toTime, @AsString()  String? requests, @AsString()  String? note, @AsString()  String? userNote, @AsString()  String? adminNote, @AsString()  String? managerTime, @AsString()  String? status, @AsString()  String? vacationCounts, @AsString()  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _VacationRequestModel():
return $default(_that.id,_that.userName,_that.section,_that.role,_that.type,_that.startDate,_that.endDate,_that.daysCount,_that.hours,_that.fromTime,_that.toTime,_that.requests,_that.note,_that.userNote,_that.adminNote,_that.managerTime,_that.status,_that.vacationCounts,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id, @AsString()  String? userName, @AsString()  String? section, @AsString()  String? role, @AsString()  String? type, @AsString()  String? startDate, @AsString()  String? endDate, @AsString()  String? daysCount, @AsString()  String? hours, @AsString()  String? fromTime, @AsString()  String? toTime, @AsString()  String? requests, @AsString()  String? note, @AsString()  String? userNote, @AsString()  String? adminNote, @AsString()  String? managerTime, @AsString()  String? status, @AsString()  String? vacationCounts, @AsString()  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _VacationRequestModel() when $default != null:
return $default(_that.id,_that.userName,_that.section,_that.role,_that.type,_that.startDate,_that.endDate,_that.daysCount,_that.hours,_that.fromTime,_that.toTime,_that.requests,_that.note,_that.userNote,_that.adminNote,_that.managerTime,_that.status,_that.vacationCounts,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VacationRequestModel extends VacationRequestModel with DiagnosticableTreeMixin {
  const _VacationRequestModel({@AsInt() this.id, @AsString() this.userName, @AsString() this.section, @AsString() this.role, @AsString() this.type, @AsString() this.startDate, @AsString() this.endDate, @AsString() this.daysCount, @AsString() this.hours, @AsString() this.fromTime, @AsString() this.toTime, @AsString() this.requests, @AsString() this.note, @AsString() this.userNote, @AsString() this.adminNote, @AsString() this.managerTime, @AsString() this.status, @AsString() this.vacationCounts, @AsString() this.createdAt}): super._();
  factory _VacationRequestModel.fromJson(Map<String, dynamic> json) => _$VacationRequestModelFromJson(json);

@override@AsInt() final  int? id;
@override@AsString() final  String? userName;
@override@AsString() final  String? section;
@override@AsString() final  String? role;
@override@AsString() final  String? type;
@override@AsString() final  String? startDate;
@override@AsString() final  String? endDate;
@override@AsString() final  String? daysCount;
@override@AsString() final  String? hours;
@override@AsString() final  String? fromTime;
@override@AsString() final  String? toTime;
/// "09:00 - 11:30" for permissions.
@override@AsString() final  String? requests;
@override@AsString() final  String? note;
@override@AsString() final  String? userNote;
@override@AsString() final  String? adminNote;
@override@AsString() final  String? managerTime;
@override@AsString() final  String? status;
@override@AsString() final  String? vacationCounts;
@override@AsString() final  String? createdAt;

/// Create a copy of VacationRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VacationRequestModelCopyWith<_VacationRequestModel> get copyWith => __$VacationRequestModelCopyWithImpl<_VacationRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VacationRequestModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'VacationRequestModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('userName', userName))..add(DiagnosticsProperty('section', section))..add(DiagnosticsProperty('role', role))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('startDate', startDate))..add(DiagnosticsProperty('endDate', endDate))..add(DiagnosticsProperty('daysCount', daysCount))..add(DiagnosticsProperty('hours', hours))..add(DiagnosticsProperty('fromTime', fromTime))..add(DiagnosticsProperty('toTime', toTime))..add(DiagnosticsProperty('requests', requests))..add(DiagnosticsProperty('note', note))..add(DiagnosticsProperty('userNote', userNote))..add(DiagnosticsProperty('adminNote', adminNote))..add(DiagnosticsProperty('managerTime', managerTime))..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('vacationCounts', vacationCounts))..add(DiagnosticsProperty('createdAt', createdAt));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VacationRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.section, section) || other.section == section)&&(identical(other.role, role) || other.role == role)&&(identical(other.type, type) || other.type == type)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.daysCount, daysCount) || other.daysCount == daysCount)&&(identical(other.hours, hours) || other.hours == hours)&&(identical(other.fromTime, fromTime) || other.fromTime == fromTime)&&(identical(other.toTime, toTime) || other.toTime == toTime)&&(identical(other.requests, requests) || other.requests == requests)&&(identical(other.note, note) || other.note == note)&&(identical(other.userNote, userNote) || other.userNote == userNote)&&(identical(other.adminNote, adminNote) || other.adminNote == adminNote)&&(identical(other.managerTime, managerTime) || other.managerTime == managerTime)&&(identical(other.status, status) || other.status == status)&&(identical(other.vacationCounts, vacationCounts) || other.vacationCounts == vacationCounts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,userName,section,role,type,startDate,endDate,daysCount,hours,fromTime,toTime,requests,note,userNote,adminNote,managerTime,status,vacationCounts,createdAt]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'VacationRequestModel(id: $id, userName: $userName, section: $section, role: $role, type: $type, startDate: $startDate, endDate: $endDate, daysCount: $daysCount, hours: $hours, fromTime: $fromTime, toTime: $toTime, requests: $requests, note: $note, userNote: $userNote, adminNote: $adminNote, managerTime: $managerTime, status: $status, vacationCounts: $vacationCounts, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$VacationRequestModelCopyWith<$Res> implements $VacationRequestModelCopyWith<$Res> {
  factory _$VacationRequestModelCopyWith(_VacationRequestModel value, $Res Function(_VacationRequestModel) _then) = __$VacationRequestModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id,@AsString() String? userName,@AsString() String? section,@AsString() String? role,@AsString() String? type,@AsString() String? startDate,@AsString() String? endDate,@AsString() String? daysCount,@AsString() String? hours,@AsString() String? fromTime,@AsString() String? toTime,@AsString() String? requests,@AsString() String? note,@AsString() String? userNote,@AsString() String? adminNote,@AsString() String? managerTime,@AsString() String? status,@AsString() String? vacationCounts,@AsString() String? createdAt
});




}
/// @nodoc
class __$VacationRequestModelCopyWithImpl<$Res>
    implements _$VacationRequestModelCopyWith<$Res> {
  __$VacationRequestModelCopyWithImpl(this._self, this._then);

  final _VacationRequestModel _self;
  final $Res Function(_VacationRequestModel) _then;

/// Create a copy of VacationRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? userName = freezed,Object? section = freezed,Object? role = freezed,Object? type = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? daysCount = freezed,Object? hours = freezed,Object? fromTime = freezed,Object? toTime = freezed,Object? requests = freezed,Object? note = freezed,Object? userNote = freezed,Object? adminNote = freezed,Object? managerTime = freezed,Object? status = freezed,Object? vacationCounts = freezed,Object? createdAt = freezed,}) {
  return _then(_VacationRequestModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,daysCount: freezed == daysCount ? _self.daysCount : daysCount // ignore: cast_nullable_to_non_nullable
as String?,hours: freezed == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as String?,fromTime: freezed == fromTime ? _self.fromTime : fromTime // ignore: cast_nullable_to_non_nullable
as String?,toTime: freezed == toTime ? _self.toTime : toTime // ignore: cast_nullable_to_non_nullable
as String?,requests: freezed == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,userNote: freezed == userNote ? _self.userNote : userNote // ignore: cast_nullable_to_non_nullable
as String?,adminNote: freezed == adminNote ? _self.adminNote : adminNote // ignore: cast_nullable_to_non_nullable
as String?,managerTime: freezed == managerTime ? _self.managerTime : managerTime // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,vacationCounts: freezed == vacationCounts ? _self.vacationCounts : vacationCounts // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
