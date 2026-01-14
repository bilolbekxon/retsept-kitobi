import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:apk/core/services/settings_service.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('uz');
  final SettingsService _settingsService = SettingsService();
  
  static const String _localePrefKey = 'app_locale';

  Locale get locale => _locale;

  LocaleProvider() {
    _loadLocale();
  }

  // Debug print helper
  void _debugPrint(String message) {
    if (kDebugMode) {
      debugPrint('🌍 LocaleProvider: $message');
    }
  }

  Future<void> _loadLocale() async {
    try {
      // Avval Firebase'dan yuklaymiz
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        try {
          final settings = await _settingsService.getUserSettings(userId);
          _locale = Locale(settings.language);
          
          // SharedPreferences'ga ham saqlaymiz (offline ishlashi uchun)
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(_localePrefKey, settings.language);
          
          _debugPrint('Firebase\'dan yuklandi: ${settings.language}');
          notifyListeners();
          return;
        } catch (e) {
          _debugPrint('Firebase xato: $e');
        }
      }
      
      // Agar Firebase'da bo'lmasa, SharedPreferences'dan olamiz
      final prefs = await SharedPreferences.getInstance();
      final languageCode = prefs.getString(_localePrefKey) ?? 'uz';
      _locale = Locale(languageCode);
      _debugPrint('Lokal xotiradan yuklandi: $languageCode');
      notifyListeners();
    } catch (e) {
      _debugPrint('Yuklashda xato: $e');
    }
  }

  Future<void> setLocale(String languageCode) async {
    try {
      // Avval lokal o'zgartiramiz (tez ishlashi uchun)
      _locale = Locale(languageCode);
      notifyListeners();
      
      // SharedPreferences'ga saqlaymiz
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localePrefKey, languageCode);
      
      // Firebase'ga ham saqlaymiz
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        await _settingsService.updateLanguage(userId, languageCode);
        _debugPrint('Saqlandi: $languageCode');
      }
    } catch (e) {
      _debugPrint('Saqlashda xato: $e');
    }
  }
}
