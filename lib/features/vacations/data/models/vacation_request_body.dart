import 'package:flowbase/exports.dart';

part 'vacation_request_body.freezed.dart';
part 'vacation_request_body.g.dart';

/// `POST /vacation-request`. Permissions send [fromTime] and [toTime]
/// (`H:i`); other types may send [endDate].
@freezed
abstract class VacationRequestBody with _$VacationRequestBody {
  const factory VacationRequestBody({
    required String startDate,
    String? endDate,
    required String type,
    required String note,
    String? fromTime,
    String? toTime,
  }) = _VacationRequestBody;

  factory VacationRequestBody.fromJson(Map<String, dynamic> json) =>
      _$VacationRequestBodyFromJson(json);
}
