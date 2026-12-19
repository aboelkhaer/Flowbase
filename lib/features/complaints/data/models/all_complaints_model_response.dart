import 'package:flowbase/exports.dart';

part 'all_complaints_model_response.freezed.dart';
part 'all_complaints_model_response.g.dart';

/// `/all-complaint`: requests a manager can review.
@freezed
abstract class AllComplaintsModelResponse with _$AllComplaintsModelResponse {
  const factory AllComplaintsModelResponse({
    @Default(<ComplaintModel>[]) List<ComplaintModel> all,
    @Default(<ComplaintModel>[]) List<ComplaintModel> pending,
  }) = _AllComplaintsModelResponse;

  factory AllComplaintsModelResponse.fromJson(Map<String, dynamic> json) =>
      _$AllComplaintsModelResponseFromJson(unwrapData(json));
}
