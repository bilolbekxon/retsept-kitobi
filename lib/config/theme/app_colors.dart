import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Ilovadagi barcha ranglar
/// Gradient ranglar app_gradients.dart da
class AppColors {
  // Private constructor - singleton
  AppColors._();

  // ============ ASOSIY RANGLAR ============
  
  /// To'q sariq-qizil gradient (Login/SignUp screen)
  static const Color orangeTop = Color(0xFFF59E42);      // To'q sariq (yuqori)
  static const Color orangeMiddle = Color(0xFFFF7B54);   // To'q qizil-sariq
  static const Color orangeBottom = Color(0xFFFF5A6E);   // Qizil (pastki)
  
  /// AppBar gradient
  static const Color appBarOrange = Color(0xFFFF8C42);   // To'q sariq
  
  /// Pushti-binafsha gradient ranglari (Settings uchun)
  static const Color gradientPurple = Color(0xFFB74BBF);  // Binafsha (chap)
  static const Color gradientPink = Color(0xFFD85CA0);    // O'rta pushti-binafsha
  static const Color gradientLightPink = Color(0xFFE76F8C); // Pushti (o'ng)

  /// Ko'k gradient ranglari (floating tugmalar uchun)
  static const Color gradientBlueLight = Color(0xFF4A90E2); // Ochiq ko'k
  static const Color gradientBlueDark = Color(0xFF357ABD);  // To'q ko'k

  /// Qora gradient ranglari (qorong'u rejim uchun)
  static const Color darkNavy = Color(0xFF1a1a2e);     // Siyohrang
  static const Color darkBlue = Color(0xFF0f3460);      // To'q ko'k
  static const Color darkPurple = Color(0xFF533483);    // To'q binafsha
  static const Color darkPinkRed = Color(0xFFe94560);   // Pushti-qizil
  static const Color darkLightPink = Color(0xFFff6b9d); // Ochiq pushti

  // ============ FON RANGLARI ============
  
  /// Retseptlar sahifasi foni
  static const Color backgroundCream = Color(0xFFFFF5F0);       // Krem
  static const Color backgroundLightOrange = Color(0xFFFFF0E6); // Och sariq
  
  /// Yorug' rejim fonlari (Settings)
  static const Color backgroundLightPurple = Color(0xFFF5E6FF); // Och binafsha
  static const Color backgroundWhite = Color(0xFFFFFFFF);       // Oq
  static const Color backgroundLightPink = Color(0xFFFFE6F0);   // Och pushti
  
  /// Qorong'u rejim fonlari
  static const Color backgroundDark = Color(0xFF0f0f1e);        // Qora
  static const Color backgroundDarkSurface = Color(0xFF1a1a2e); // Yuzaki

  // ============ MATN RANGLARI ============
  
  static const Color textPrimary = Color(0xFF1a1a2e);           // Asosiy matn
  static const Color textSecondary = Color(0xFF6B7280);         // Ikkinchi matn
  static const Color textHint = Color(0xFF9CA3AF);              // Hint matn
  static const Color textWhite = Color(0xFFFFFFFF);             // Oq matn
  static const Color textWhite70 = Color(0xB3FFFFFF);           // Och oq (70%)

  // ============ STATUS RANGLARI ============
  
  static const Color success = Color(0xFF10B981);   // Muvaffaqiyat (yashil)
  static const Color error = Color(0xFFEF4444);     // Xato (qizil)
  static const Color warning = Color(0xFFF59E0B);   // Ogohlantirish (sariq)
  static const Color info = Color(0xFF3B82F6);      // Ma'lumot (ko'k)

  // ============ WIDGET RANGLARI ============
  
  /// Setting card gradient ranglari
  static const Color settingBlue = Color(0xFF60A5FA);     // Ko'k
  static const Color settingPurple = Color(0xFFA78BFA);   // Binafsha
  static const Color settingOrange = Color(0xFFFB923C);   // To'q sariq
  static const Color settingGreen = Color(0xFF34D399);    // Yashil
  static const Color settingRed = Color(0xFFF87171);      // Qizil

  // ============ SOYA RANGLARI ============
  
  static Color shadow(double opacity) => Colors.black.withOpacity(opacity);
  static Color whiteShadow(double opacity) => Colors.white.withOpacity(opacity);
  
  // ============ YORDAMCHI METODLAR ============
  
  /// Gradient rangni opacity bilan qaytarish
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
  
  /// Rangni brightness ga ko'ra tanlash
  static Color adaptive(Color light, Color dark, Brightness brightness) {
    return brightness == Brightness.light ? light : dark;
  }
}

/// Rang to'plamlari (Color schemes)
/// Yangilangan: Siyohrang va pushti ranglar
class ColorSchemes {
  ColorSchemes._();
  
  /// Til setting uchun - siyohrang-pushti
  static const languageGradient = [
    Color(0xFF1a1a2e),  // Siyohrang
    Color(0xFFe94560),  // Pushti
  ];
  
  /// Tema setting uchun - siyohrang-pushti
  static const themeGradient = [
    Color(0xFF1a1a2e),  // Siyohrang
    Color(0xFFe94560),  // Pushti
  ];
  
  /// Shrift setting uchun - siyohrang-pushti
  static const fontGradient = [
    Color(0xFF1a1a2e),  // Siyohrang
    Color(0xFFe94560),  // Pushti
  ];
  
  /// Bildirishnomalar uchun - siyohrang-pushti
  static const notificationGradient = [
    Color(0xFF1a1a2e),  // Siyohrang
    Color(0xFFe94560),  // Pushti
  ];
  
  /// Chiqish uchun - siyohrang-pushti
  static const logoutGradient = [
    Color(0xFF1a1a2e),  // Siyohrang
    Color(0xFFe94560),  // Pushti
  ];
}
