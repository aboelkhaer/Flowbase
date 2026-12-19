import 'package:flowbase/exports.dart';

part 'complaints_model_response.freezed.dart';
part 'complaints_model_response.g.dart';

/// `/complaint`: the employee's own requests.
@freezed
abstract class ComplaintsModelResponse with _$ComplaintsModelResponse {
  const factory ComplaintsModelResponse({
    @Default(<ComplaintModel>[]) List<ComplaintModel> data,
  }) = _ComplaintsModelResponse;

  factory ComplaintsModelResponse.fromJson(Map<String, dynamic> json) =>
      _$ComplaintsModelResponseFromJson(json);
}
