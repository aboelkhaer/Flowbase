import 'package:flowbase/exports.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

enum TaskStatus {
  pending('pending', AppStrings.statusPending, AppColors.warning),
  inProgress('in_progress', AppStrings.statusInProgress, AppColors.primary),
  done('done', AppStrings.statusDone, AppColors.success);

  const TaskStatus(this.apiValue, this.label, this.color);

  final String apiValue;
  final String label;
  final Color color;

  static TaskStatus? fromApi(String? value) {
    for (final status in values) {
      if (status.apiValue == value?.trim().toLowerCase()) return status;
    }
    return null;
  }
}

@freezed
abstract class TaskModel with _$TaskModel {
  const factory TaskModel({
    @AsInt() int? id,
    @AsString() String? title,
    @AsString() String? description,
    @AsString() String? status,
    @AsString() String? statusLabel,
    @AsString() String? priority,
    @AsString() String? priorityLabel,
    @AsString() String? dueDate,
    @JsonKey(fromJson: nameFromJson) String? company,
    @JsonKey(fromJson: nameFromJson) String? section,
    @JsonKey(fromJson: nameFromJson) String? creator,
    @Default(<TaskAssigneeModel>[]) List<TaskAssigneeModel> assignees,
  }) = _TaskModel;

  const TaskModel._();

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);

  TaskStatus? get taskStatus => TaskStatus.fromApi(status);

  String get displayStatus =>
      statusLabel ?? taskStatus?.label ?? status ?? AppStrings.notAvailable;

  String? get displayPriority => priorityLabel ?? priority;
}

@freezed
abstract class TaskAssigneeModel with _$TaskAssigneeModel {
  const factory TaskAssigneeModel({@AsInt() int? id, @AsString() String? name}) =
      _TaskAssigneeModel;

  factory TaskAssigneeModel.fromJson(Map<String, dynamic> json) =>
      _$TaskAssigneeModelFromJson(json);
}
