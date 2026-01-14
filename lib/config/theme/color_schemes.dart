import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Settings ekrani uchun gradient ranglar
class ColorSchemes {
  // Til (Language)
  static List<Color> get languageGradient => [
    const Color(0xFF6366F1), // Indigo
    const Color(0xFF8B5CF6), // Purple
  ];
  
  static List<Color> get languageGradientLight => [
    const Color(0xFF818CF8), // Light Indigo
    const Color(0xFFA78BFA), // Light Purple
  ];

  // Tema (Theme)
  static List<Color> get themeGradient => [
    const Color(0xFFEC4899), // Pink
    const Color(0xFFF472B6), // Light Pink
  ];
  
  static List<Color> get themeGradientLight => [
    const Color(0xFFF472B6), // Light Pink
    const Color(0xFFFBBF24), // Yellow
  ];

  // Bildirishnomalar (Notifications)
  static List<Color> get notificationGradient => [
    const Color(0xFF10B981), // Green
    const Color(0xFF34D399), // Light Green
  ];
  
  static List<Color> get notificationGradientLight => [
    const Color(0xFF34D399), // Light Green
    const Color(0xFF6EE7B7), // Lighter Green
  ];

  // Chiqish (Logout)
  static List<Color> get logoutGradient => [
    const Color(0xFFEF4444), // Red
    const Color(0xFFF87171), // Light Red
  ];
  
  static List<Color> get logoutGradientLight => [
    const Color(0xFFF87171), // Light Red
    const Color(0xFFFCA5A5), // Lighter Red
  ];
  
  // Test - Ball qo'shish
  static List<Color> get testGradient => [
    const Color(0xFF10B981), // Green
    const Color(0xFF34D399), // Light Green
  ];
  
  static List<Color> get testGradientLight => [
    const Color(0xFF4CAF50), // Material Green
    const Color(0xFF81C784), // Light Material Green
  ];

  // Dark mode uchun gradient olish
  static List<Color> getGradient(String type, {bool isDark = true}) {
    switch (type) {
      case 'language':
        return isDark ? languageGradient : languageGradientLight;
      case 'theme':
        return isDark ? themeGradient : themeGradientLight;
      case 'notification':
        return isDark ? notificationGradient : notificationGradientLight;
      case 'logout':
        return isDark ? logoutGradient : logoutGradientLight;
      case 'test':
        return isDark ? testGradient : testGradientLight;
      default:
        return isDark ? languageGradient : languageGradientLight;
    }
  }
}
