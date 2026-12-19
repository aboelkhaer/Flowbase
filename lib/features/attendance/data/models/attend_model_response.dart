import 'package:flowbase/exports.dart';

part 'attend_model_response.freezed.dart';
part 'attend_model_response.g.dart';

/// `/attend-v2` result. A late clock-in comes back with
/// [requiresDelayReason] (on a 200 or a 422) and must be sent again with
/// `asked_note`.
@freezed
abstract class AttendModelResponse with _$AttendModelResponse {
  const factory AttendModelResponse({
    @AsString() String? message,
    @AsBool() bool? requiresDelayReason,
    @AsString() String? delayMinutes,
  }) = _AttendModelResponse;

  const AttendModelResponse._();

  factory AttendModelResponse.fromJson(Map<String, dynamic> json) =>
      _$AttendModelResponseFromJson(mergeData(json));

  bool get needsDelayReason => requiresDelayReason ?? false;
}
