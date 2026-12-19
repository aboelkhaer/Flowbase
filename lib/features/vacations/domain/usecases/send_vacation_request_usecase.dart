import 'package:flowbase/exports.dart';

/// A leave or permission request as filled in the form.
class VacationRequestParams {
  const VacationRequestParams({
    required this.type,
    required this.startDate,
    required this.note,
    this.endDate,
    this.fromTime,
    this.toTime,
  });

  static const int maxNoteLength = 255;

  final VacationTypeModel type;
  final DateTime startDate;
  final DateTime? endDate;
  final TimeOfDay? fromTime;
  final TimeOfDay? toTime;
  final String note;

  /// The backend's rules, checked before sending: permissions need a time
  /// range that ends after it starts, an end date can't precede the start
  /// date, and the note is required and at most 255 characters.
  String? validate() {
    final trimmedNote = note.trim();
    if (trimmedNote.isEmpty) return AppStrings.noteRequired;
    if (trimmedNote.length > maxNoteLength) {
      return AppStrings.textTooLong(maxNoteLength);
    }
    if (type.isHourly) {
      final from = fromTime;
      final to = toTime;
      if (from == null || to == null) return AppStrings.timeRequired;
      if (_minutes(to) <= _minutes(from)) return AppStrings.toTimeBeforeFrom;
    } else if (endDate case final end? when _day(end).isBefore(_day(startDate))) {
      return AppStrings.endDateBeforeStart;
    }
    return null;
  }

  VacationRequestBody toBody() {
    final from = fromTime;
    final to = toTime;
    final end = endDate;
    return VacationRequestBody(
      startDate: AppFormatters.apiDate(startDate),
      endDate: type.isHourly || end == null ? null : AppFormatters.apiDate(end),
      type: type.value ?? '',
      note: note.trim(),
      fromTime: type.isHourly && from != null ? AppFormatters.apiTime(from) : null,
      toTime: type.isHourly && to != null ? AppFormatters.apiTime(to) : null,
    );
  }

  static int _minutes(TimeOfDay time) => time.hour * 60 + time.minute;

  static DateTime _day(DateTime date) =>
      DateTime(date.year, date.month, date.day);
}

class SendVacationRequestUseCase
    implements BaseUseCase<VacationRequestParams, String?> {
  const SendVacationRequestUseCase(this._repository);

  final VacationsRepository _repository;

  @override
  Future<Either<Failure, String?>> excute(VacationRequestParams input) async {
    final error = input.validate();
    if (error != null) {
      return Left(Failure(DataSource.unprocessableEntity.code, error));
    }
    return _repository.sendRequest(input.toBody());
  }
}
