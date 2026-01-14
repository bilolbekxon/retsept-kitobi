import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:apk/core/services/settings_service.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  final SettingsService _settingsService = SettingsService();
  
  static const String _themePrefKey = 'theme_mode';

  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadTheme();
  }

  // Debug print helper
  void _debugPrint(String message) {
    if (kDebugMode) {
      debugPrint('🎨 ThemeProvider: $message');
    }
  }

  Future<void> _loadTheme() async {
    try {
      // Avval Firebase'dan yuklaymiz
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        try {
          final settings = await _settingsService.getUserSettings(userId);
          _themeMode = _getThemeModeFromString(settings.theme);
          
          // SharedPreferences'ga ham saqlaymiz (offline ishlashi uchun)
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(_themePrefKey, settings.theme);
          
          _debugPrint('Firebase\'dan yuklandi: ${settings.theme}');
          notifyListeners();
          return;
        } catch (e) {
          _debugPrint('Firebase xato: $e');
        }
      }
      
      // Agar Firebase'da bo'lmasa, SharedPreferences'dan olamiz
      final prefs = await SharedPreferences.getInstance();
      final themeName = prefs.getString(_themePrefKey) ?? 'system';
      _themeMode = _getThemeModeFromString(themeName);
      _debugPrint('Lokal xotiradan yuklandi: $themeName');
      notifyListeners();
    } catch (e) {
      _debugPrint('Yuklashda xato: $e');
    }
  }

  Future<void> setTheme(String theme) async {
    try {
      // Avval lokal o'zgartiramiz (tez ishlashi uchun)
      _themeMode = _getThemeModeFromString(theme);
      notifyListeners();
      
      // SharedPreferences'ga saqlaymiz
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themePrefKey, theme);
      
      // Firebase'ga ham saqlaymiz
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        await _settingsService.updateTheme(userId, theme);
        _debugPrint('Saqlandi: $theme');
      }
    } catch (e) {
      _debugPrint('Saqlashda xato: $e');
    }
  }

  ThemeMode _getThemeModeFromString(String theme) {
    switch (theme) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  String get currentThemeString {
    switch (_themeMode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      default:
        return 'system';
    }
  }

  // Gradient ranglar
  static const gradientColors = [
    Color(0xFF1a1a2e), // Siyohrang (to'q ko'k-qora)
    Color(0xFF0f3460), // O'rta to'q ko'k
    Color(0xFF533483), // To'q binafsha
    Color(0xFFe94560), // Pushti-qizil
    Color(0xFFff6b9d), // Ochiq pushti
  ];

  // ===================================
  // LIGHT THEME - YORQIN TEMA
  // ===================================
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        primary: const Color(0xFFe94560), // Pushti
        secondary: const Color(0xFFff6b9d), // Ochiq pushti
        surface: Colors.white,
        background: const Color(0xFFf8f9fa),
        error: Colors.red.shade400,
      ),
      scaffoldBackgroundColor: const Color(0xFFf8f9fa),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titleTextStyle: GoogleFonts.tapestry(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1a1a2e),
        ),
        contentTextStyle: GoogleFonts.tapestry(
          fontSize: 16,
          color: Colors.grey.shade700,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
      ),
      listTileTheme: ListTileThemeData(
        textColor: Colors.grey.shade800,
        iconColor: Colors.grey.shade700,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFe94560),
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFFe94560),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFe94560), width: 2),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  // ===================================
  // DARK THEME - QORONG'U TEMA
  // ===================================
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFFff6b9d), // Pushti
        secondary: Color(0xFFe94560), // To'q pushti
        surface: Color(0xFF1e1e2e), // Och qora
        background: Color(0xFF16161f), // To'q qora
        error: Color(0xFFff5252),
        onSurface: Color(0xFFe0e0e0), // Matn rangi
        onBackground: Color(0xFFe0e0e0), // Background ustidagi matn
      ),
      scaffoldBackgroundColor: const Color(0xFF16161f),
      
      // AppBar
      appBarTheme:  AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: GoogleFonts.tapestry(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      
      // Dialog
      dialogTheme: DialogThemeData(
        backgroundColor: const Color(0xFF1e1e2e),
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titleTextStyle: GoogleFonts.tapestry(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        contentTextStyle  : GoogleFonts.tapestry(
          fontSize: 16,
          color: Color(0xFFe0e0e0),
        ),
      ),
      
      // Bottom Sheet
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Color(0xFF1e1e2e),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
      ),
      
      // ListTile
      listTileTheme:   ListTileThemeData(
        textColor: Colors.white,
        iconColor: Color(0xFFff6b9d),
        titleTextStyle: GoogleFonts.tapestry(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        subtitleTextStyle: GoogleFonts.tapestry(
          color: Color(0xFFa0a0a0),
          fontSize: 14,
        ),
      ),
      
      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFe94560),
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFFff6b9d),
        ),
      ),
      
      // Input fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF1e1e2e),
        hintStyle: GoogleFonts.tapestry(color: Color(0xFF808080)),
        labelStyle: GoogleFonts.tapestry(color: Color(0xFFa0a0a0)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2a2a3e), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFff6b9d), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFff5252), width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFff5252), width: 2),
        ),
      ),
      
      // Cards
      cardTheme: CardThemeData(
        color: const Color(0xFF1e1e2e),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      
      // Text theme
      textTheme: TextTheme(
        displayLarge: GoogleFonts.tapestry(color: Colors.white),
        displayMedium: GoogleFonts.tapestry(color: Colors.white),
        displaySmall: GoogleFonts.tapestry(color: Colors.white),
        headlineLarge: GoogleFonts.tapestry(color: Colors.white),
        headlineMedium: GoogleFonts.tapestry(color: Colors.white),
        headlineSmall: GoogleFonts.tapestry(color: Colors.white),
        titleLarge: GoogleFonts.tapestry(color: Colors.white),
        titleMedium: GoogleFonts.tapestry(color: Colors.white),
        titleSmall: GoogleFonts.tapestry(color: Colors.white
        
        
        
        ),
        bodyLarge: GoogleFonts.tapestry(color: Color(0xFFe0e0e0)),
        bodyMedium: GoogleFonts.tapestry(color: Color(0xFFe0e0e0)),
        bodySmall: GoogleFonts.tapestry(color: Color(0xFFa0a0a0)),
        labelLarge: GoogleFonts.tapestry(color: Color(0xFFe0e0e0)),
        labelMedium: GoogleFonts.tapestry(color: Color(0xFFa0a0a0)),
        labelSmall: GoogleFonts.tapestry(color: Color(0xFF808080)),
      ),
      
      // Icon theme
      iconTheme: const IconThemeData(
        color: Color(0xFFff6b9d),
      ),
      
      // Divider
      dividerTheme: const DividerThemeData(
        color: Color(0xFF2a2a3e),
        thickness: 1,
      ),
    );
  }
}
