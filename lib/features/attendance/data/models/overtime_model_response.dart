import 'package:flowbase/exports.dart';

part 'overtime_model_response.freezed.dart';
part 'overtime_model_response.g.dart';

/// `/overtime`. Ending overtime returns [overtimeBonus].
@freezed
abstract class OvertimeModelResponse with _$OvertimeModelResponse {
  const factory OvertimeModelResponse({
    @AsString() String? message,
    @AsString() String? overtimeBonus,
  }) = _OvertimeModelResponse;

  factory OvertimeModelResponse.fromJson(Map<String, dynamic> json) =>
      _$OvertimeModelResponseFromJson(mergeData(json));
}
