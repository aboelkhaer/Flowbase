import 'package:flowbase/exports.dart';

/// Form validators that return a user-facing error, or null when valid.
abstract final class AppValidators {
  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static const int minNewPasswordLength = 6;

  static String? email(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return AppStrings.emailRequired;
    if (!_emailPattern.hasMatch(email)) return AppStrings.emailInvalid;
    return null;
  }

  /// Sign-in only checks presence; the backend decides if it is correct.
  static String? password(String? value) =>
      (value == null || value.isEmpty) ? AppStrings.passwordRequired : null;

  static String? newPassword(String? value) {
    if (value == null || value.isEmpty) return AppStrings.passwordRequired;
    if (value.length < minNewPasswordLength) {
      return AppStrings.passwordTooShort;
    }
    return null;
  }

  static FormFieldValidator<String> confirmPassword(
    TextEditingController newPassword,
  ) =>
      (value) => value == newPassword.text ? null : AppStrings.passwordsMismatch;

  static FormFieldValidator<String> required(String message) =>
      (value) => (value == null || value.trim().isEmpty) ? message : null;

  /// Required text between [min] and [max] characters (after trimming).
  static FormFieldValidator<String> text({
    required String requiredMessage,
    int min = 1,
    int? max,
  }) => (value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return requiredMessage;
    if (text.length < min) return AppStrings.textTooShort(min);
    if (max != null && text.length > max) return AppStrings.textTooLong(max);
    return null;
  };
}
