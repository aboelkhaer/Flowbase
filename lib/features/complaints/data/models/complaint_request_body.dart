import 'package:flowbase/exports.dart';

part 'complaint_request_body.freezed.dart';
part 'complaint_request_body.g.dart';

/// `POST /complaint-request`.
@freezed
abstract class ComplaintRequestBody with _$ComplaintRequestBody {
  const factory ComplaintRequestBody({
    required String type,
    required String userNote,
  }) = _ComplaintRequestBody;

  factory ComplaintRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ComplaintRequestBodyFromJson(json);
}
