import 'package:flowbase/exports.dart';

part 'attend_request_body.freezed.dart';
part 'attend_request_body.g.dart';

/// `POST /attend-v2`. [type] is `in` or `out`; [askedNote] is the delay
/// reason on a late clock-in.
@freezed
abstract class AttendRequestBody with _$AttendRequestBody {
  const factory AttendRequestBody({
    required double latitude,
    required double longitude,
    required String type,
    String? askedNote,
  }) = _AttendRequestBody;

  factory AttendRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AttendRequestBodyFromJson(json);
}
