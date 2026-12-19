import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Typed access to locally persisted app data.
///
/// Every key must be listed in [keys]; [SharedPreferencesWithCache] rejects
/// keys outside its allow list.
class AppPreferences {
  const AppPreferences(this._preferences);

  final SharedPreferencesWithCache _preferences;

  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'auth_user';
  static const String _isDarkModeKey = 'is_dark_mode';
  static const String _hasSeenOnboardingKey = 'has_seen_onboarding';

  static const Set<String> keys = {
    _tokenKey,
    _userKey,
    _isDarkModeKey,
    _hasSeenOnboardingKey,
  };

  // Session
  String? getToken() => _preferences.getString(_tokenKey);

  Future<void> setToken(String token) =>
      _preferences.setString(_tokenKey, token);

  Map<String, dynamic>? getUser() {
    final rawUser = _preferences.getString(_userKey);
    if (rawUser == null) return null;
    try {
      final decoded = jsonDecode(rawUser);
      return decoded is Map<String, dynamic> ? decoded : null;
    } on FormatException {
      return null;
    }
  }

  Future<void> setUser(Map<String, dynamic> user) =>
      _preferences.setString(_userKey, jsonEncode(user));

  /// Removes the token and cached user but keeps device settings (theme).
  Future<void> clearSession() async {
    await _preferences.remove(_tokenKey);
    await _preferences.remove(_userKey);
  }

  // Theme
  bool isDarkMode() => _preferences.getBool(_isDarkModeKey) ?? false;

  Future<void> setDarkMode(bool isDarkMode) =>
      _preferences.setBool(_isDarkModeKey, isDarkMode);

  // Onboarding
  bool hasSeenOnboarding() =>
      _preferences.getBool(_hasSeenOnboardingKey) ?? false;

  Future<void> setHasSeenOnboarding(bool value) =>
      _preferences.setBool(_hasSeenOnboardingKey, value);
}
