import 'package:flowbase/exports.dart';

part 'task_status_request_body.freezed.dart';
part 'task_status_request_body.g.dart';

/// `POST /tasks/{id}/status`: `pending`, `in_progress` or `done`.
@freezed
abstract class TaskStatusRequestBody with _$TaskStatusRequestBody {
  const factory TaskStatusRequestBody({required String status}) =
      _TaskStatusRequestBody;

  factory TaskStatusRequestBody.fromJson(Map<String, dynamic> json) =>
      _$TaskStatusRequestBodyFromJson(json);
}
