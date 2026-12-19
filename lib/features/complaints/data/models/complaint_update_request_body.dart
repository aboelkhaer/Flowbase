import 'package:flowbase/exports.dart';

part 'complaint_update_request_body.freezed.dart';
part 'complaint_update_request_body.g.dart';

/// `PUT /complaint-update/{id}`: [status] is `Accepted` or `Not Accept`,
/// [adminTime] is `Y-m-d H:i:s`.
@freezed
abstract class ComplaintUpdateRequestBody with _$ComplaintUpdateRequestBody {
  const factory ComplaintUpdateRequestBody({
    required String status,
    required String adminNote,
    required String adminTime,
  }) = _ComplaintUpdateRequestBody;

  factory ComplaintUpdateRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ComplaintUpdateRequestBodyFromJson(json);
}
