import 'package:shared_preferences/shared_preferences.dart';

/// Persists the anonymous user identity across app restarts.
///
/// After the name+phone onboarding screen registers a user, the returned
/// RideUser.id is stored here. Every subsequent API call passes this id
/// instead of a Serverpod auth token.
class UserPrefs {
  static const _keyUserId = 'rb_user_id';
  static const _keyUserName = 'rb_user_name';
  static const _keyUserPhone = 'rb_user_phone';

  /// Stored user id, or null if the user has not completed onboarding.
  static Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyUserId);
  }

  /// Stored user name.
  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName);
  }

  /// Stored user phone.
  static Future<String?> getUserPhone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserPhone);
  }

  /// Saves the user identity after successful registration.
  static Future<void> saveUser({
    required int id,
    required String name,
    required String phone,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyUserId, id);
    await prefs.setString(_keyUserName, name);
    await prefs.setString(_keyUserPhone, phone);
  }

  /// Clears all stored user data (for testing / sign-out).
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUserName);
    await prefs.remove(_keyUserPhone);
  }
}
