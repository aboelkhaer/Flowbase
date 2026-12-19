import 'package:flowbase/exports.dart';

part 'sync_programs_model_response.freezed.dart';
part 'sync_programs_model_response.g.dart';

/// `POST /sync-programs-per-company`.
@freezed
abstract class SyncProgramsModelResponse with _$SyncProgramsModelResponse {
  const factory SyncProgramsModelResponse({
    @AsString() String? message,
    @AsInt() int? recordsInserted,
    @AsInt() int? recordsSkipped,
  }) = _SyncProgramsModelResponse;

  factory SyncProgramsModelResponse.fromJson(Map<String, dynamic> json) =>
      _$SyncProgramsModelResponseFromJson(mergeData(json));
}
