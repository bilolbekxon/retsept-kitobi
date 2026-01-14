import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Ilovadagi barcha gradient ta'riflari
/// YANGILANGAN: Light rejimda yorqinroq gradientlar
class AppGradients {
  AppGradients._();

  // ============ ASOSIY GRADIENTLAR ============
  
  /// Jigarrang-to'q sariq gradient (Orange)
  static const LinearGradient primaryOrange = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFF6B00),        // To'q jigarrang
      Color(0xFFFF8C00),        // O'rta jigarrang
      Color(0xFFFFA500),        // Yorqin jigarrang
    ],
  );
  
  /// Siyohrang-pushti gradient (Dark mode)
  static const LinearGradient primaryDark = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.darkNavy,        // #1a1a2e - Siyohrang
      AppColors.darkPurple,      // #533483 - To'q binafsha
      AppColors.darkPinkRed,     // #e94560 - Pushti-qizil
    ],
  );
  
  /// Yorqin gradient (Light mode)
  static const LinearGradient primaryLight = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFF69B4),        // Hot pink
      Color(0xFFFF1493),        // Deep pink
      Color(0xFFFF69B4),        // Hot pink
    ],
  );
  
  /// AppBar uchun gradient (Dark)
  static const LinearGradient appBarDark = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.darkNavy,        // #1a1a2e - Siyohrang
      AppColors.darkPinkRed,     // #e94560 - Pushti
    ],
  );
  
  /// AppBar uchun gradient (Light)
  static const LinearGradient appBarLight = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFFFF69B4),        // Hot pink
      Color(0xFFFF1493),        // Deep pink
    ],
  );
  
  /// Default appBar (backward compatibility)
  static const LinearGradient appBar = appBarDark;
  
  /// Primary gradient (Dark)
  static const LinearGradient primaryDarkFull = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.darkNavy,        // #1a1a2e - Siyohrang
      AppColors.darkPurple,      // #533483 - Binafsha
      AppColors.darkPinkRed,     // #e94560 - Pushti
    ],
  );
  
  /// Primary gradient (Light)
  static const LinearGradient primaryLightFull = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFF69B4),        // Hot pink
      Color(0xFFFF1493),        // Deep pink
      Color(0xFFFF69B4),        // Hot pink
    ],
  );

  /// Default primary
  static const LinearGradient primary = primaryDarkFull;

  /// Blue gradient (Dark)
  static const LinearGradient blueDark = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.darkNavy,
      AppColors.darkPinkRed,
    ],
  );
  
  /// Blue gradient (Light)
  static const LinearGradient blueLight = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFF69B4),
      Color(0xFFFF1493),
    ],
  );

  /// Default blue
  static const LinearGradient blue = blueDark;

  /// Qora gradient (Dark mode header)
  static const LinearGradient dark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.darkNavy,
      AppColors.darkBlue,
      AppColors.darkPurple,
    ],
  );

  // ============ FON GRADIENTLARI ============
  
  /// Light mode fon - yorqin pushti
  static const LinearGradient backgroundLight = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFFE5EC),         // Juda och pushti
      Color(0xFFFFF0F5),         // Oq-pushti
      Color(0xFFFFFFFF),         // Oq
    ],
  );

  /// Dark mode fon
  static const LinearGradient backgroundDark = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.backgroundDark,
      AppColors.backgroundDarkSurface,
    ],
  );

  /// Profil kartasi foni (Light)
  static const LinearGradient profileCardLight = LinearGradient(
    colors: [
      Color(0xFFFFFFFF),         // Oq
      Color(0xFFFFE5EC),         // Och pushti
    ],
  );

  /// Profil kartasi foni (Dark)
  static LinearGradient profileCardDark = LinearGradient(
    colors: [
      AppColors.darkNavy.withOpacity(0.7),
      AppColors.darkBlue.withOpacity(0.5),
    ],
  );

  // ============ SETTING CARD GRADIENTLARI ============
  
  /// Language (Dark)
  static const LinearGradient languageDark = LinearGradient(
    colors: [
      AppColors.darkNavy,
      AppColors.darkPinkRed,
    ],
  );
  
  /// Language (Light)
  static const LinearGradient languageLight = LinearGradient(
    colors: [
      Color(0xFFFF69B4),
      Color(0xFFFF1493),
    ],
  );
  
  /// Theme (Dark)
  static const LinearGradient themeDark = LinearGradient(
    colors: [
      AppColors.darkNavy,
      AppColors.darkPinkRed,
    ],
  );
  
  /// Theme (Light)
  static const LinearGradient themeLight = LinearGradient(
    colors: [
      Color(0xFFFF69B4),
      Color(0xFFFF1493),
    ],
  );
  
  /// Font (Dark)
  static const LinearGradient fontDark = LinearGradient(
    colors: [
      AppColors.darkNavy,
      AppColors.darkPinkRed,
    ],
  );
  
  /// Font (Light)
  static const LinearGradient fontLight = LinearGradient(
    colors: [
      Color(0xFFFF69B4),
      Color(0xFFFF1493),
    ],
  );
  
  /// Notification (Dark)
  static const LinearGradient notificationDark = LinearGradient(
    colors: [
      AppColors.darkNavy,
      AppColors.darkPinkRed,
    ],
  );
  
  /// Notification (Light)
  static const LinearGradient notificationLight = LinearGradient(
    colors: [
      Color(0xFFFF69B4),
      Color(0xFFFF1493),
    ],
  );
  
  /// Logout (Dark)
  static const LinearGradient logoutDark = LinearGradient(
    colors: [
      AppColors.darkNavy,
      AppColors.darkPinkRed,
    ],
  );
  
  /// Logout (Light)
  static const LinearGradient logoutLight = LinearGradient(
    colors: [
      Color(0xFFFF69B4),
      Color(0xFFFF1493),
    ],
  );

  // Backward compatibility
  static const LinearGradient language = languageDark;
  static const LinearGradient theme = themeDark;
  static const LinearGradient font = fontDark;
  static const LinearGradient notification = notificationDark;
  static const LinearGradient logout = logoutDark;

  // ============ BOTTOM NAVIGATION GRADIENTLARI ============
  
  /// Bottom nav (Dark)
  static const LinearGradient bottomNavDark = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.darkNavy,
      AppColors.darkPurple,
      AppColors.darkPinkRed,
      AppColors.darkLightPink,
    ],
  );
  
  /// Bottom nav (Light)
  static const LinearGradient bottomNavLight = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFFFFFFFF),         // Oq
      Color(0xFFFFE5EC),         // Och pushti
      Color(0xFFFF69B4),         // Hot pink
    ],
  );
  
  /// Default bottom nav
  static const LinearGradient bottomNav = bottomNavDark;
  
  /// Bottom nav item (Light)
  static const LinearGradient bottomNavItemLight = LinearGradient(
    colors: [
      Color(0xFFFF69B4),
      Color(0xFFFF1493),
    ],
  );

  /// Bottom nav item (Dark)
  static LinearGradient bottomNavItemDark = LinearGradient(
    colors: [
      AppColors.darkPinkRed.withOpacity(0.3),
      AppColors.darkLightPink.withOpacity(0.3),
    ],
  );

  // ============ YORDAMCHI METODLAR ============
  
  /// Tema bo'yicha to'g'ri gradient olish
  static LinearGradient getAppBar(bool isDark) {
    return isDark ? appBarDark : appBarLight;
  }
  
  static LinearGradient getPrimary(bool isDark) {
    return isDark ? primaryDarkFull : primaryLightFull;
  }
  
  static LinearGradient getBottomNav(bool isDark) {
    return isDark ? bottomNavDark : bottomNavLight;
  }
  
  static LinearGradient getLanguage(bool isDark) {
    return isDark ? languageDark : languageLight;
  }
  
  static LinearGradient getTheme(bool isDark) {
    return isDark ? themeDark : themeLight;
  }
  
  static LinearGradient getFont(bool isDark) {
    return isDark ? fontDark : fontLight;
  }
  
  static LinearGradient getNotification(bool isDark) {
    return isDark ? notificationDark : notificationLight;
  }
  
  static LinearGradient getLogout(bool isDark) {
    return isDark ? logoutDark : logoutLight;
  }

  /// Custom gradient yaratish
  static LinearGradient custom({
    required List<Color> colors,
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) {
    return LinearGradient(
      begin: begin,
      end: end,
      colors: colors,
    );
  }

  /// Brightness ga ko'ra gradient tanlash
  static LinearGradient adaptive({
    required LinearGradient light,
    required LinearGradient dark,
    required Brightness brightness,
  }) {
    return brightness == Brightness.light ? light : dark;
  }

  /// Gradient ranglarni opacity bilan
  static LinearGradient withOpacity(LinearGradient gradient, double opacity) {
    return LinearGradient(
      begin: gradient.begin,
      end: gradient.end,
      colors: gradient.colors.map((c) => c.withOpacity(opacity)).toList(),
    );
  }
}

/// Gradient kombinatsiyalari - tayyor gradient to'plamlari
class GradientCombos {
  GradientCombos._();
  
  /// Success
  static const LinearGradient success = LinearGradient(
    colors: [
      AppColors.success,
      Color(0xFF059669),
    ],
  );
  
  /// Error
  static const LinearGradient error = LinearGradient(
    colors: [
      AppColors.error,
      Color(0xFFDC2626),
    ],
  );
  
  /// Warning
  static const LinearGradient warning = LinearGradient(
    colors: [
      AppColors.warning,
      Color(0xFFD97706),
    ],
  );
  
  /// Info
  static const LinearGradient info = LinearGradient(
    colors: [
      AppColors.info,
      Color(0xFF2563EB),
    ],
  );
}

/// ColorSchemes - Barcha ekranlar uchun tayyor gradient sxemalari
class ColorSchemes {
  ColorSchemes._();
  
  // Settings ekrani uchun
  static const LinearGradient languageGradient = LinearGradient(
    colors: [Color(0xFFFF69B4), Color(0xFFFF1493)],
  );
  
  static const LinearGradient themeGradient = LinearGradient(
    colors: [Color(0xFFFF69B4), Color(0xFFFF1493)],
  );
  
  static const LinearGradient notificationGradient = LinearGradient(
    colors: [Color(0xFFFF69B4), Color(0xFFFF1493)],
  );
  
  static const LinearGradient logoutGradient = LinearGradient(
    colors: [Color(0xFFFF69B4), Color(0xFFFF1493)],
  );
}
