import 'package:shared_preferences/shared_preferences.dart';

class RememberedCredentials {
  final String email;
  final String password;
  const RememberedCredentials({required this.email, required this.password});
}

/// Persists login credentials locally when "Remember Me" is checked, so the
/// login screen can prefill them on next visit. Cleared explicitly on
/// account deletion; survives a normal logout by design.
class RememberMeManager {
  static const _emailKey = 'remember_me_email';
  static const _passwordKey = 'remember_me_password';
  static const _enabledKey = 'remember_me_enabled';

  static Future<void> save({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, true);
    await prefs.setString(_emailKey, email);
    await prefs.setString(_passwordKey, password);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_enabledKey);
    await prefs.remove(_emailKey);
    await prefs.remove(_passwordKey);
  }

  static Future<RememberedCredentials?> getSaved() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_enabledKey) != true) return null;

    final email = prefs.getString(_emailKey);
    final password = prefs.getString(_passwordKey);
    if (email == null || password == null) return null;

    return RememberedCredentials(email: email, password: password);
  }

  static Future<String?> getSavedEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_emailKey);
  }
}
