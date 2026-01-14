import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _emailKey = 'user_email';
  static const String _usernameKey = 'user_username';
  static const String _avatarPathKey = 'user_avatar_path';
  static const String _avatarUrlKey = 'user_avatar_url';

  // Email
  Future<void> saveEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_emailKey, email);
  }

  Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_emailKey);
  }

  // Username
  Future<void> saveUsername(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usernameKey, username);
  }

  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_usernameKey);
  }

  // Avatar Path (local file)
  Future<void> saveAvatarPath(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_avatarPathKey, path);
  }

  Future<String?> getAvatarPath() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_avatarPathKey);
  }

  // Avatar URL (from Firebase)
  Future<void> saveAvatarUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_avatarUrlKey, url);
  }

  Future<String?> getAvatarUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_avatarUrlKey);
  }

  // Clear all
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_emailKey);
    await prefs.remove(_usernameKey);
    await prefs.remove(_avatarPathKey);
    await prefs.remove(_avatarUrlKey);
  }

  // Clear specific key
  Future<void> clearKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Map user-friendly names to actual keys
    String actualKey;
    switch (key) {
      case 'user_email':
        actualKey = _emailKey;
        break;
      case 'user_username':
        actualKey = _usernameKey;
        break;
      case 'user_avatar':
        actualKey = _avatarPathKey;
        break;
      case 'user_avatar_url':
        actualKey = _avatarUrlKey;
        break;
      default:
        actualKey = key;
    }
    
    await prefs.remove(actualKey);
  }
}
