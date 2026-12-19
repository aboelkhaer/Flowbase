import 'package:flowbase/exports.dart';

/// Converts between API values and what screens display.
abstract final class AppFormatters {
  static final DateFormat _apiDate = DateFormat('yyyy-MM-dd');
  static final DateFormat _apiDateTime = DateFormat('yyyy-MM-dd HH:mm:ss');
  static final DateFormat _displayDate = DateFormat('d MMM yyyy');
  static final DateFormat _displayDayDate = DateFormat('EEE, d MMM');
  static final DateFormat _displayDateTime = DateFormat('d MMM yyyy, h:mm a');
  static final NumberFormat _amount = NumberFormat('#,##0.##');
  static final NumberFormat _percent = NumberFormat('0.#');

  /// `Y-m-d`.
  static String apiDate(DateTime date) => _apiDate.format(date);

  /// `Y-m-d H:i:s`.
  static String apiDateTime(DateTime dateTime) =>
      _apiDateTime.format(dateTime);

  /// `H:i`, zero-padded 24-hour time.
  static String apiTime(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:'
      '${time.minute.toString().padLeft(2, '0')}';

  static DateTime? tryParseDate(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return DateTime.tryParse(value.trim())?.toLocal();
  }

  /// The raw value is shown when it isn't a date the app can read.
  static String date(String? value) =>
      _format(value, (date) => _displayDate.format(date));

  static String dayDate(String? value) =>
      _format(value, (date) => _displayDayDate.format(date));

  static String dateTime(String? value) =>
      _format(value, (date) => _displayDateTime.format(date));

  static String displayDate(DateTime date) => _displayDate.format(date);

  /// "80.00" → "80%".
  static String percent(String? value) {
    final number = _parseNumber(value);
    if (number == null) return value ?? AppStrings.notAvailable;
    return '${_percent.format(number)}%';
  }

  /// "8000.00" → "8,000".
  static String amount(String? value) {
    final number = _parseNumber(value);
    if (number == null) return value ?? AppStrings.notAvailable;
    return _amount.format(number);
  }

  static String _format(String? value, String Function(DateTime) format) {
    final parsed = tryParseDate(value);
    if (parsed != null) return format(parsed);
    return (value == null || value.trim().isEmpty)
        ? AppStrings.notAvailable
        : value;
  }

  static double? _parseNumber(String? value) =>
      double.tryParse((value ?? '').trim().replaceAll(',', ''));
}
