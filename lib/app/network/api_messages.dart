/// Exact messages the backend uses for states the app reacts to.
abstract final class ApiMessages {
  static const String featureNotEnabled =
      'This feature is not enabled for your tenant.';
  static const String accountDeactivated = 'Your account is deactivated';

  static bool isFeatureNotEnabled(String? message) =>
      _matches(message, featureNotEnabled);

  static bool isAccountDeactivated(String? message) =>
      _matches(message, accountDeactivated);

  static bool _matches(String? message, String expected) =>
      message != null && _normalize(message) == _normalize(expected);

  static String _normalize(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'[.!\s]+$'), '');
}
