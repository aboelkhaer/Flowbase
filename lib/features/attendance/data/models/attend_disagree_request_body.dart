import 'package:flowbase/exports.dart';

part 'attend_disagree_request_body.freezed.dart';
part 'attend_disagree_request_body.g.dart';

/// `POST /attend_disagree/{id}`: the employee disputes a punch record.
@freezed
abstract class AttendDisagreeRequestBody with _$AttendDisagreeRequestBody {
  const factory AttendDisagreeRequestBody({required String disagreeNote}) =
      _AttendDisagreeRequestBody;

  factory AttendDisagreeRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AttendDisagreeRequestBodyFromJson(json);
}
