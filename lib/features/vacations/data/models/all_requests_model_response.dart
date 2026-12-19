import 'package:flowbase/exports.dart';

part 'all_requests_model_response.freezed.dart';
part 'all_requests_model_response.g.dart';

/// `/all-requests`: requests a manager can review.
@freezed
abstract class AllRequestsModelResponse with _$AllRequestsModelResponse {
  const factory AllRequestsModelResponse({
    @Default(<VacationRequestModel>[]) List<VacationRequestModel> all,
    @Default(<VacationRequestModel>[]) List<VacationRequestModel> pending,
  }) = _AllRequestsModelResponse;

  factory AllRequestsModelResponse.fromJson(Map<String, dynamic> json) =>
      _$AllRequestsModelResponseFromJson(unwrapData(json));
}
