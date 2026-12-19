import 'package:flowbase/exports.dart';

part 'tasks_model_response.freezed.dart';
part 'tasks_model_response.g.dart';

/// `/tasks`. Tasks are created on the dashboard, never from the app.
@freezed
abstract class TasksModelResponse with _$TasksModelResponse {
  const factory TasksModelResponse({
    @AsBool() bool? canCreate,
    @AsBool() bool? canUpdate,
    @Default(<TaskModel>[]) List<TaskModel> data,
  }) = _TasksModelResponse;

  factory TasksModelResponse.fromJson(Map<String, dynamic> json) =>
      _$TasksModelResponseFromJson(json);
}
