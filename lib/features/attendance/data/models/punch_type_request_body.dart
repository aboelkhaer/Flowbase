import 'package:flowbase/exports.dart';

part 'punch_type_request_body.freezed.dart';
part 'punch_type_request_body.g.dart';

/// Body of `/break` and `/overtime`: [type] is `in` (start) or `out` (end).
@freezed
abstract class PunchTypeRequestBody with _$PunchTypeRequestBody {
  const factory PunchTypeRequestBody({required String type}) =
      _PunchTypeRequestBody;

  factory PunchTypeRequestBody.fromJson(Map<String, dynamic> json) =>
      _$PunchTypeRequestBodyFromJson(json);
}
