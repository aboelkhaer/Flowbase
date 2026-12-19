import 'package:flowbase/exports.dart';

part 'attendance_model_response.freezed.dart';
part 'attendance_model_response.g.dart';

/// The backend spells the list key `attendnce`.
Object? _readRecords(Map<dynamic, dynamic> json, String key) =>
    json['attendnce'] ?? json['attendance'];

/// `/attendance`: this month's records and attendance rate.
@freezed
abstract class AttendanceModelResponse with _$AttendanceModelResponse {
  const factory AttendanceModelResponse({
    @AsString() String? percentage,
    @JsonKey(readValue: _readRecords)
    @Default(<AttendanceRecordModel>[])
    List<AttendanceRecordModel> records,
  }) = _AttendanceModelResponse;

  factory AttendanceModelResponse.fromJson(Map<String, dynamic> json) =>
      _$AttendanceModelResponseFromJson(unwrapData(json));
}

@freezed
abstract class AttendanceRecordModel with _$AttendanceRecordModel {
  const factory AttendanceRecordModel({
    @AsInt() int? id,
    @AsString() String? date,
    @AsString() String? attend,
    @AsString() String? leave,
    @AsString() String? delay,
    @AsString() String? points,
    @AsString() String? userName,
    @JsonKey(name: 'time_in_SSt') @AsString() String? timeAtWork,
    @AsString() String? askedNote,
    @AsString() String? reportProblems,
    @AsString() String? totalOvertimeHours,
  }) = _AttendanceRecordModel;

  factory AttendanceRecordModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceRecordModelFromJson(json);
}
