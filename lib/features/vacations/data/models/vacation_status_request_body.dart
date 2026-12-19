import 'package:flowbase/exports.dart';

part 'vacation_status_request_body.freezed.dart';
part 'vacation_status_request_body.g.dart';

/// `PUT /vacations-update/{id}`: [status] is `Accepted` or `Not Accept`.
@freezed
abstract class VacationStatusRequestBody with _$VacationStatusRequestBody {
  const factory VacationStatusRequestBody({required String status}) =
      _VacationStatusRequestBody;

  factory VacationStatusRequestBody.fromJson(Map<String, dynamic> json) =>
      _$VacationStatusRequestBodyFromJson(json);
}
