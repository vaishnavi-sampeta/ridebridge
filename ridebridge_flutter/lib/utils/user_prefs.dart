import 'package:shared_preferences/shared_preferences.dart';

/// Persists the anonymous user identity across app restarts.
///
/// After the name+phone onboarding screen registers a user, the returned
/// RideUser.id is stored here. Every subsequent API call passes this id
/// instead of a Serverpod auth token. The chosen role is stored too, so the
/// app can route straight to the right home flow and skip role selection
/// until the user switches roles from the profile screen.
class UserPrefs {
  static const _keyUserId = 'rb_user_id';
  static const _keyUserName = 'rb_user_name';
  static const _keyUserPhone = 'rb_user_phone';
  static const _keyUserRole = 'rb_user_role';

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

  /// Stored role ('driver' | 'passenger'), or null if not chosen yet.
  static Future<String?> getUserRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserRole);
  }

  /// Saves the user identity after successful registration.
  static Future<void> saveUser({
    required int id,
    required String name,
    required String phone,
    String? role,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyUserId, id);
    await prefs.setString(_keyUserName, name);
    await prefs.setString(_keyUserPhone, phone);
    if (role != null) await prefs.setString(_keyUserRole, role);
  }

  /// Saves only the chosen role.
  static Future<void> saveRole(String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserRole, role);
  }

  /// Clears all stored user data (for testing / sign-out).
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUserName);
    await prefs.remove(_keyUserPhone);
    await prefs.remove(_keyUserRole);
  }
}
