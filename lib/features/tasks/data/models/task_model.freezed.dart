// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskModel implements DiagnosticableTreeMixin {

@AsInt() int? get id;@AsString() String? get title;@AsString() String? get description;@AsString() String? get status;@AsString() String? get statusLabel;@AsString() String? get priority;@AsString() String? get priorityLabel;@AsString() String? get dueDate;@JsonKey(fromJson: nameFromJson) String? get company;@JsonKey(fromJson: nameFromJson) String? get section;@JsonKey(fromJson: nameFromJson) String? get creator; List<TaskAssigneeModel> get assignees;
/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskModelCopyWith<TaskModel> get copyWith => _$TaskModelCopyWithImpl<TaskModel>(this as TaskModel, _$identity);

  /// Serializes this TaskModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as TaskModel;
  properties
    ..add(DiagnosticsProperty('type', 'TaskModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('title', _this.title))..add(DiagnosticsProperty('description', _this.description))..add(DiagnosticsProperty('status', _this.status))..add(DiagnosticsProperty('statusLabel', _this.statusLabel))..add(DiagnosticsProperty('priority', _this.priority))..add(DiagnosticsProperty('priorityLabel', _this.priorityLabel))..add(DiagnosticsProperty('dueDate', _this.dueDate))..add(DiagnosticsProperty('company', _this.company))..add(DiagnosticsProperty('section', _this.section))..add(DiagnosticsProperty('creator', _this.creator))..add(DiagnosticsProperty('assignees', _this.assignees));
}

@override
bool operator ==(Object other) {
  final _this = this as TaskModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.priorityLabel, _this.priorityLabel) || other.priorityLabel == _this.priorityLabel)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.creator, _this.creator) || other.creator == _this.creator)&&const DeepCollectionEquality().equals(other.assignees, _this.assignees));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskModel;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.status,_this.statusLabel,_this.priority,_this.priorityLabel,_this.dueDate,_this.company,_this.section,_this.creator,const DeepCollectionEquality().hash(_this.assignees));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as TaskModel;
  return 'TaskModel(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, priority: ${_this.priority}, priorityLabel: ${_this.priorityLabel}, dueDate: ${_this.dueDate}, company: ${_this.company}, section: ${_this.section}, creator: ${_this.creator}, assignees: ${_this.assignees})';
}


}

/// @nodoc
abstract mixin class $TaskModelCopyWith<$Res>  {
  factory $TaskModelCopyWith(TaskModel value, $Res Function(TaskModel) _then) = _$TaskModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id,@AsString() String? title,@AsString() String? description,@AsString() String? status,@AsString() String? statusLabel,@AsString() String? priority,@AsString() String? priorityLabel,@AsString() String? dueDate,@JsonKey(fromJson: nameFromJson) String? company,@JsonKey(fromJson: nameFromJson) String? section,@JsonKey(fromJson: nameFromJson) String? creator, List<TaskAssigneeModel> assignees
});




}
/// @nodoc
class _$TaskModelCopyWithImpl<$Res>
    implements $TaskModelCopyWith<$Res> {
  _$TaskModelCopyWithImpl(this._self, this._then);

  final TaskModel _self;
  final $Res Function(TaskModel) _then;

/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? description = freezed,Object? status = freezed,Object? statusLabel = freezed,Object? priority = freezed,Object? priorityLabel = freezed,Object? dueDate = freezed,Object? company = freezed,Object? section = freezed,Object? creator = freezed,Object? assignees = null,}) {
  return _then(TaskModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusLabel: freezed == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String?,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String?,priorityLabel: freezed == priorityLabel ? _self.priorityLabel : priorityLabel // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,creator: freezed == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as String?,assignees: null == assignees ? _self.assignees : assignees // ignore: cast_nullable_to_non_nullable
as List<TaskAssigneeModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskModel].
extension TaskModelPatterns on TaskModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskModel value)  $default,){
final _that = this;
switch (_that) {
case _TaskModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskModel value)?  $default,){
final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? title, @AsString()  String? description, @AsString()  String? status, @AsString()  String? statusLabel, @AsString()  String? priority, @AsString()  String? priorityLabel, @AsString()  String? dueDate, @JsonKey(fromJson: nameFromJson)  String? company, @JsonKey(fromJson: nameFromJson)  String? section, @JsonKey(fromJson: nameFromJson)  String? creator,  List<TaskAssigneeModel> assignees)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.status,_that.statusLabel,_that.priority,_that.priorityLabel,_that.dueDate,_that.company,_that.section,_that.creator,_that.assignees);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@AsInt()  int? id, @AsString()  String? title, @AsString()  String? description, @AsString()  String? status, @AsString()  String? statusLabel, @AsString()  String? priority, @AsString()  String? priorityLabel, @AsString()  String? dueDate, @JsonKey(fromJson: nameFromJson)  String? company, @JsonKey(fromJson: nameFromJson)  String? section, @JsonKey(fromJson: nameFromJson)  String? creator,  List<TaskAssigneeModel> assignees)  $default,) {final _that = this;
switch (_that) {
case _TaskModel():
return $default(_that.id,_that.title,_that.description,_that.status,_that.statusLabel,_that.priority,_that.priorityLabel,_that.dueDate,_that.company,_that.section,_that.creator,_that.assignees);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@AsInt()  int? id, @AsString()  String? title, @AsString()  String? description, @AsString()  String? status, @AsString()  String? statusLabel, @AsString()  String? priority, @AsString()  String? priorityLabel, @AsString()  String? dueDate, @JsonKey(fromJson: nameFromJson)  String? company, @JsonKey(fromJson: nameFromJson)  String? section, @JsonKey(fromJson: nameFromJson)  String? creator,  List<TaskAssigneeModel> assignees)?  $default,) {final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.status,_that.statusLabel,_that.priority,_that.priorityLabel,_that.dueDate,_that.company,_that.section,_that.creator,_that.assignees);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskModel extends TaskModel with DiagnosticableTreeMixin {
  const _TaskModel({@AsInt() this.id, @AsString() this.title, @AsString() this.description, @AsString() this.status, @AsString() this.statusLabel, @AsString() this.priority, @AsString() this.priorityLabel, @AsString() this.dueDate, @JsonKey(fromJson: nameFromJson) this.company, @JsonKey(fromJson: nameFromJson) this.section, @JsonKey(fromJson: nameFromJson) this.creator,  List<TaskAssigneeModel> assignees = const <TaskAssigneeModel>[]}): _assignees = assignees,super._();
  factory _TaskModel.fromJson(Map<String, dynamic> json) => _$TaskModelFromJson(json);

@override@AsInt() final  int? id;
@override@AsString() final  String? title;
@override@AsString() final  String? description;
@override@AsString() final  String? status;
@override@AsString() final  String? statusLabel;
@override@AsString() final  String? priority;
@override@AsString() final  String? priorityLabel;
@override@AsString() final  String? dueDate;
@override@JsonKey(fromJson: nameFromJson) final  String? company;
@override@JsonKey(fromJson: nameFromJson) final  String? section;
@override@JsonKey(fromJson: nameFromJson) final  String? creator;
 final  List<TaskAssigneeModel> _assignees;
@override@JsonKey() List<TaskAssigneeModel> get assignees {
  if (_assignees is EqualUnmodifiableListView) return _assignees;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assignees);
}


/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskModelCopyWith<_TaskModel> get copyWith => __$TaskModelCopyWithImpl<_TaskModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TaskModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('title', title))..add(DiagnosticsProperty('description', description))..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('statusLabel', statusLabel))..add(DiagnosticsProperty('priority', priority))..add(DiagnosticsProperty('priorityLabel', priorityLabel))..add(DiagnosticsProperty('dueDate', dueDate))..add(DiagnosticsProperty('company', company))..add(DiagnosticsProperty('section', section))..add(DiagnosticsProperty('creator', creator))..add(DiagnosticsProperty('assignees', assignees));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.priorityLabel, priorityLabel) || other.priorityLabel == priorityLabel)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.company, company) || other.company == company)&&(identical(other.section, section) || other.section == section)&&(identical(other.creator, creator) || other.creator == creator)&&const DeepCollectionEquality().equals(other.assignees, _assignees));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,status,statusLabel,priority,priorityLabel,dueDate,company,section,creator,const DeepCollectionEquality().hash(_assignees));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TaskModel(id: $id, title: $title, description: $description, status: $status, statusLabel: $statusLabel, priority: $priority, priorityLabel: $priorityLabel, dueDate: $dueDate, company: $company, section: $section, creator: $creator, assignees: $assignees)';
}


}

/// @nodoc
abstract mixin class _$TaskModelCopyWith<$Res> implements $TaskModelCopyWith<$Res> {
  factory _$TaskModelCopyWith(_TaskModel value, $Res Function(_TaskModel) _then) = __$TaskModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id,@AsString() String? title,@AsString() String? description,@AsString() String? status,@AsString() String? statusLabel,@AsString() String? priority,@AsString() String? priorityLabel,@AsString() String? dueDate,@JsonKey(fromJson: nameFromJson) String? company,@JsonKey(fromJson: nameFromJson) String? section,@JsonKey(fromJson: nameFromJson) String? creator, List<TaskAssigneeModel> assignees
});




}
/// @nodoc
class __$TaskModelCopyWithImpl<$Res>
    implements _$TaskModelCopyWith<$Res> {
  __$TaskModelCopyWithImpl(this._self, this._then);

  final _TaskModel _self;
  final $Res Function(_TaskModel) _then;

/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? description = freezed,Object? status = freezed,Object? statusLabel = freezed,Object? priority = freezed,Object? priorityLabel = freezed,Object? dueDate = freezed,Object? company = freezed,Object? section = freezed,Object? creator = freezed,Object? assignees = null,}) {
  return _then(_TaskModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusLabel: freezed == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String?,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String?,priorityLabel: freezed == priorityLabel ? _self.priorityLabel : priorityLabel // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,creator: freezed == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as String?,assignees: null == assignees ? _self._assignees : assignees // ignore: cast_nullable_to_non_nullable
as List<TaskAssigneeModel>,
  ));
}


}


/// @nodoc
mixin _$TaskAssigneeModel implements DiagnosticableTreeMixin {

@AsInt() int? get id;@AsString() String? get name;
/// Create a copy of TaskAssigneeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskAssigneeModelCopyWith<TaskAssigneeModel> get copyWith => _$TaskAssigneeModelCopyWithImpl<TaskAssigneeModel>(this as TaskAssigneeModel, _$identity);

  /// Serializes this TaskAssigneeModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as TaskAssigneeModel;
  properties
    ..add(DiagnosticsProperty('type', 'TaskAssigneeModel'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('name', _this.name));
}

@override
bool operator ==(Object other) {
  final _this = this as TaskAssigneeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskAssigneeModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskAssigneeModel;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as TaskAssigneeModel;
  return 'TaskAssigneeModel(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $TaskAssigneeModelCopyWith<$Res>  {
  factory $TaskAssigneeModelCopyWith(TaskAssigneeModel value, $Res Function(TaskAssigneeModel) _then) = _$TaskAssigneeModelCopyWithImpl;
@useResult
$Res call({
@AsInt() int? id,@AsString() String? name
});




}
/// @nodoc
class _$TaskAssigneeModelCopyWithImpl<$Res>
    implements $TaskAssigneeModelCopyWith<$Res> {
  _$TaskAssigneeModelCopyWithImpl(this._self, this._then);

  final TaskAssigneeModel _self;
  final $Res Function(TaskAssigneeModel) _then;

/// Create a copy of TaskAssigneeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(TaskAssigneeModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskAssigneeModel].
extension TaskAssigneeModelPatterns on TaskAssigneeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskAssigneeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskAssigneeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskAssigneeModel value)  $default,){
final _that = this;
switch (_that) {
case _TaskAssigneeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskAssigneeModel value)?  $default,){
final _that = this;
switch (_that) {
case _TaskAssigneeModel() when $default != null:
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
case _TaskAssigneeModel() when $default != null:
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
case _TaskAssigneeModel():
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
case _TaskAssigneeModel() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskAssigneeModel with DiagnosticableTreeMixin implements TaskAssigneeModel {
  const _TaskAssigneeModel({@AsInt() this.id, @AsString() this.name});
  factory _TaskAssigneeModel.fromJson(Map<String, dynamic> json) => _$TaskAssigneeModelFromJson(json);

@override@AsInt() final  int? id;
@override@AsString() final  String? name;

/// Create a copy of TaskAssigneeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskAssigneeModelCopyWith<_TaskAssigneeModel> get copyWith => __$TaskAssigneeModelCopyWithImpl<_TaskAssigneeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskAssigneeModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TaskAssigneeModel'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskAssigneeModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TaskAssigneeModel(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$TaskAssigneeModelCopyWith<$Res> implements $TaskAssigneeModelCopyWith<$Res> {
  factory _$TaskAssigneeModelCopyWith(_TaskAssigneeModel value, $Res Function(_TaskAssigneeModel) _then) = __$TaskAssigneeModelCopyWithImpl;
@override @useResult
$Res call({
@AsInt() int? id,@AsString() String? name
});




}
/// @nodoc
class __$TaskAssigneeModelCopyWithImpl<$Res>
    implements _$TaskAssigneeModelCopyWith<$Res> {
  __$TaskAssigneeModelCopyWithImpl(this._self, this._then);

  final _TaskAssigneeModel _self;
  final $Res Function(_TaskAssigneeModel) _then;

/// Create a copy of TaskAssigneeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_TaskAssigneeModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
