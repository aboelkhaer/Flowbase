import 'package:flowbase/exports.dart';

part 'message_model_response.freezed.dart';
part 'message_model_response.g.dart';

/// `{ "message": "..." }`, the body most write endpoints return.
@freezed
abstract class MessageModelResponse with _$MessageModelResponse {
  const factory MessageModelResponse({String? message}) = _MessageModelResponse;

  factory MessageModelResponse.fromJson(Map<String, dynamic> json) =>
      _$MessageModelResponseFromJson(json);
}
