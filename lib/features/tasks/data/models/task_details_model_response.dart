import 'package:flowbase/exports.dart';

part 'task_details_model_response.freezed.dart';
part 'task_details_model_response.g.dart';

/// `/tasks/{id}`.
@freezed
abstract class TaskDetailsModelResponse with _$TaskDetailsModelResponse {
  const factory TaskDetailsModelResponse({
    TaskModel? data,
    @AsBool() bool? canUpdate,
  }) = _TaskDetailsModelResponse;

  factory TaskDetailsModelResponse.fromJson(Map<String, dynamic> json) =>
      _$TaskDetailsModelResponseFromJson(json);
}
