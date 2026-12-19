import 'package:flowbase/exports.dart';

part 'api_error_model.freezed.dart';
part 'api_error_model.g.dart';

/// Error body returned by the API, for example:
/// `{"message": "The given data was invalid.", "errors": {"email": ["Taken."]}}`
@freezed
abstract class ApiErrorModel with _$ApiErrorModel {
  const factory ApiErrorModel({String? message, Map<String, dynamic>? errors}) =
      _ApiErrorModel;

  const ApiErrorModel._();

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  /// The display message of an error body, or null when [data] isn't a JSON
  /// object or carries no message.
  static String? tryParseMessage(Object? data) {
    if (data is! Map<String, dynamic>) return null;
    try {
      final message = ApiErrorModel.fromJson(data).displayMessage?.trim();
      return (message == null || message.isEmpty) ? null : message;
    } catch (_) {
      return null;
    }
  }

  /// The first field-level validation message, falling back to [message].
  String? get displayMessage {
    for (final value in errors?.values ?? const <Object?>[]) {
      switch (value) {
        case [final String first, ...]:
          return first;
        case final String text when text.isNotEmpty:
          return text;
      }
    }
    return message;
  }
}
