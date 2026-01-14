import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:apk/features/auth/services/auth_service.dart';
import 'package:apk/features/auth/login/signin_screen.dart';
import 'package:apk/features/profile/models/user_profile.dart';
import 'package:apk/features/profile/models/avatar_option.dart';
import 'package:apk/core/services/settings_service.dart';
import 'package:flutter_svg/flutter_svg.dart';
// Yangi importlar
import 'package:apk/config/theme/app_colors.dart';
import 'package:apk/config/theme/app_gradients.dart';
import 'package:apk/config/theme/color_schemes.dart' as schemes;
import 'package:apk/features/settings/widgets/profile_header.dart';
import 'package:apk/features/settings/widgets/setting_card.dart';
import 'package:apk/features/settings/widgets/setting_switch.dart';
import 'package:apk/features/settings/widgets/section_title.dart';
import 'package:apk/features/settings/dialogs/language_dialog.dart';
import 'package:apk/features/settings/dialogs/theme_dialog.dart';
import 'package:apk/utils/theme_provider.dart';
import 'package:apk/utils/locale_provider.dart';
import 'package:apk/utils/app_localizations.dart';
import 'package:apk/pages/connectivity_test_page.dart';
import 'package:apk/services/connectivity_service.dart';

/// YANGILANGAN SETTINGS SCREEN - Provider bilan sinxronlashtirilgan
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _settingsService = SettingsService();
  final _authService = AuthService();
  final _usernameController = TextEditingController();
  
  bool _isLoading = false;
  bool _notifications = true;
  UserProfile? _currentProfile;
  bool _isGoogleLinked = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    final userId = _authService.currentUser?.uid;
    if (userId != null) {
      try {
        print('📥 User ma\'lumotlarini yuklash: $userId');
        
        final profile = await _settingsService.getUserProfile(userId);
        final settings = await _settingsService.getUserSettings(userId);
        
        // Google bilan bog'langanligini tekshirish
        final user = _authService.currentUser;
        final hasGoogleProvider = user?.providerData.any(
          (info) => info.providerId == 'google.com'
        ) ?? false;
        
        print('✅ Profile yuklandi: username=${profile?.username}');
        print('🔗 Google linked: $hasGoogleProvider');
        
        setState(() {
          _currentProfile = profile;
          _notifications = settings.notifications;
          _usernameController.text = profile?.username ?? '';
          _isGoogleLinked = hasGoogleProvider;
        });
      } catch (e) {
        print('❌ Ma\'lumotlarni yuklashda xato: $e');
        _showError(AppLocalizations.of(context).error + ': $e');
      }
    } else {
      print('⚠️ User ID topilmadi');
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localeProvider = Provider.of<LocaleProvider>(context);
    
    // Tema rangi
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? const Color(0xFF16161f) : const Color(0xFFf8f9fa);
    
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          // Profil Header
          ProfileHeader(
            avatarUrl: _currentProfile?.avatarUrl,
            username: _currentProfile?.username ?? loc.loading,
            email: _currentProfile?.email ?? '',
            onAvatarTap: _showAvatarPicker,
            onEditTap: _showEditUsernameDialog,
            title: loc.settings,
            subtitle: loc.profileSettings,
            gradientColors: isDark
                ? const [
                    AppColors.darkNavy,
                    AppColors.darkPurple,
                    AppColors.darkPinkRed,
                  ]
                : const [
                    Color(0xFFFF6B9D),
                    Color(0xFFFF8FAB),
                    Color(0xFFFFB4C8),
                  ],
          ),
          
          // Sozlamalar ro'yxati
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      SectionTitle(title: loc.appSettings),
                      const SizedBox(height: 12),
                      
                      // Til
                      SettingCard(
                        icon: Icons.language,
                        title: loc.language,
                        subtitle: _getLanguageName(localeProvider.locale.languageCode),
                        onTap: _onLanguageTap,
                        gradient: LinearGradient(
                          colors: schemes.ColorSchemes.getGradient('language', isDark: isDark),
                        ),
                      ),
                      const SizedBox(height: 12),
                      
                      // Tema
                      SettingCard(
                        icon: Icons.palette,
                        title: loc.theme,
                        subtitle: _getThemeName(themeProvider.currentThemeString),
                        onTap: _onThemeTap,
                        gradient: LinearGradient(
                          colors: schemes.ColorSchemes.getGradient('theme', isDark: isDark),
                        ),
                      ),
                      const SizedBox(height: 12),
                      
                      // Internet Test
                      Consumer<ConnectivityService>(
                        builder: (context, connectivity, _) {
                          return SettingCard(
                            icon: connectivity.isConnected ? Icons.wifi : Icons.wifi_off,
                            title: 'Internet Test',
                            subtitle: connectivity.isConnected 
                              ? 'Internet ulangan (${connectivity.connectionType})' 
                              : 'Internet yo\'q',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ConnectivityTestPage(),
                                ),
                              );
                            },
                            gradient: LinearGradient(
                              colors: connectivity.isConnected
                                ? (isDark
                                  ? [const Color(0xFF4CAF50), const Color(0xFF66BB6A)]
                                  : [const Color(0xFF4CAF50), const Color(0xFF81C784)])
                                : (isDark
                                  ? [const Color(0xFFE53935), const Color(0xFFEF5350)]
                                  : [const Color(0xFFF44336), const Color(0xFFEF5350)]),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      
                      // Bildirishnomalar
                      SettingSwitch(
                        icon: Icons.notifications,
                        title: loc.notifications,
                        subtitle: loc.notificationsDesc,
                        value: _notifications,
                        onChanged: _toggleNotifications,
                        gradient: LinearGradient(
                          colors: schemes.ColorSchemes.getGradient('notification', isDark: isDark),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      SectionTitle(title: loc.account),
                      const SizedBox(height: 12),
                      
                      // Google bilan ulash
                      if (!_isGoogleLinked)
                        SettingCard(
                          icon: Icons.link,
                          title: loc.linkWithGoogle,
                          subtitle: loc.linkWithGoogleDesc,
                          onTap: _linkGoogleAccount,
                          gradient: LinearGradient(
                            colors: isDark
                                ? [
                                    const Color(0xFF4285F4),
                                    const Color(0xFF34A853),
                                  ]
                                : [
                                    const Color(0xFF4285F4),
                                    const Color(0xFF5FA3FF),
                                  ],
                          ),
                        ),
                      if (!_isGoogleLinked)
                        const SizedBox(height: 12),
                      
                      // Google bilan ulangan
                      if (_isGoogleLinked)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: isDark
                                  ? [
                                      const Color(0xFF2a2a3e),
                                      const Color(0xFF1e1e2e),
                                    ]
                                  : [
                                      const Color(0xFFE8F5E9),
                                      const Color(0xFFC8E6C9),
                                    ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Image.asset(
                                  'assets/images/google_logo.png',
                                  width: 24,
                                  height: 24,
                                  errorBuilder: (context, error, stackTrace) => const Icon(
                                    Icons.link,
                                    color: Color(0xFF4285F4),
                                    size: 24,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          loc.linkedWithGoogle,
                                          style: GoogleFonts.tapestry(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: isDark ? Colors.white : Colors.grey.shade800,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Icon(
                                          Icons.check_circle,
                                          color: isDark ? const Color(0xFF4CAF50) : const Color(0xFF2E7D32),
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      loc.linkedWithGoogleDesc,
                                      style: GoogleFonts.tapestry(
                                        fontSize: 13,
                                        color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (_isGoogleLinked)
                        const SizedBox(height: 12),
                      
                      // Chiqish
                      SettingCard(
                        icon: Icons.logout,
                        title: loc.logout,
                        subtitle: loc.logoutDesc,
                        onTap: _signOut,
                        gradient: LinearGradient(
                          colors: schemes.ColorSchemes.getGradient('logout', isDark: isDark),
                        ),
                        isDestructive: true,
                      ),
                      
                      const SizedBox(height: 100),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  // ============ EVENT HANDLERS ============

  void _onLanguageTap() {
    final loc = AppLocalizations.of(context);
    final localeProvider = Provider.of<LocaleProvider>(context, listen: false);
    
    showLanguageDialog(
      context: context,
      currentLanguage: localeProvider.locale.languageCode,
      onLanguageSelected: (language) async {
        print('🌍 Til o\'zgartirish: $language');
        
        // Provider avtomatik Firebase'ga ham saqlaydi
        await localeProvider.setLocale(language);
        
        _showSuccess(loc.languageChanged);
      },
    );
  }

  void _onThemeTap() {
    final loc = AppLocalizations.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final localeProvider = Provider.of<LocaleProvider>(context, listen: false);
    
    showThemeDialog(
      context: context,
      currentTheme: themeProvider.currentThemeString,
      currentLanguage: localeProvider.locale.languageCode,
      onThemeSelected: (theme) async {
        print('🎨 Theme o\'zgartirish: $theme');
        
        // Provider avtomatik Firebase'ga ham saqlaydi
        await themeProvider.setTheme(theme);
        
        _showSuccess(loc.themeChanged);
      },
    );
  }

  // ============ BACKEND FUNCTIONS ============

  Future<void> _toggleNotifications(bool value) async {
    final loc = AppLocalizations.of(context);
    setState(() {
      _notifications = value;
      _isLoading = true;
    });
    
    try {
      final userId = _authService.currentUser?.uid;
      if (userId != null) {
        await _settingsService.toggleNotifications(userId, value);
        _showSuccess(value ? loc.notificationsEnabled : loc.notificationsDisabled);
      }
    } catch (e) {
      _showError(loc.error + ': $e');
      // Xato bo'lsa qaytaramiz
      setState(() => _notifications = !value);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updateUsername() async {
    final loc = AppLocalizations.of(context);
    final newUsername = _usernameController.text.trim();
    
    if (newUsername.isEmpty) {
      _showError(loc.usernameEmpty);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final userId = _authService.currentUser?.uid;
      if (userId != null) {
        await _settingsService.updateUsername(userId, newUsername);
        await _loadUserData();
        _showSuccess(loc.usernameChanged);
        Navigator.pop(context);
      }
    } catch (e) {
      _showError(loc.error + ': $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showEditUsernameDialog() {
    final loc = AppLocalizations.of(context);
    _usernameController.text = _currentProfile?.username ?? '';
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dialogBg = isDark ? const Color(0xFF1a1a2e) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.grey.shade800;
    final secondaryTextColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;
    final inputBg = isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade100;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: dialogBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [AppColors.darkPinkRed, AppColors.darkPurple]
                      : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.edit, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                loc.editUsername,
                style: GoogleFonts.tapestry(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              loc.newUsername + ':',
              style: GoogleFonts.tapestry(
                color: secondaryTextColor,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _usernameController,
              autofocus: true,
              style: GoogleFonts.tapestry(color: textColor, fontSize: 16),
              decoration: InputDecoration(
                labelText: loc.newUsername,
                labelStyle: GoogleFonts.tapestry(color: secondaryTextColor),
                prefixIcon: Icon(
                  Icons.person,
                  color: isDark ? AppColors.darkPinkRed : const Color(0xFFFF69B4),
                ),
                filled: true,
                fillColor: inputBg,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade300,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: isDark ? AppColors.darkPinkRed : const Color(0xFFFF69B4),
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'ℹ️ ${loc.newUsername} leaderboard\'da ko\'rinadi',
              style: GoogleFonts.tapestry(
                color: secondaryTextColor,
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              loc.cancel,
              style: GoogleFonts.tapestry(color: secondaryTextColor),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [AppColors.darkPinkRed, AppColors.darkPurple]
                    : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ElevatedButton(
              onPressed: _updateUsername,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                loc.save,
                style: GoogleFonts.tapestry(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAvatarPicker() {
    final loc = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dialogBg = isDark ? const Color(0xFF1e1e2e) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.grey.shade800;
    final handleColor = isDark ? Colors.grey.shade600 : Colors.grey.shade300;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: dialogBg,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: handleColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              loc.selectAvatar,
              style: GoogleFonts.tapestry(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: AvatarOption.availableAvatars.length,
              itemBuilder: (context, index) {
                final avatar = AvatarOption.availableAvatars[index];
                final isSelected = _currentProfile?.avatarUrl == avatar.imagePath;
                
                return GestureDetector(
                  onTap: () async {
                    Navigator.pop(context);
                    setState(() => _isLoading = true);
                    try {
                      final userId = _authService.currentUser?.uid;
                      if (userId != null) {
                        await _settingsService.updateAvatar(userId, avatar.imagePath);
                        await _loadUserData();
                        _showSuccess(loc.avatarChanged);
                      }
                    } catch (e) {
                      _showError(loc.error + ': $e');
                    } finally {
                      setState(() => _isLoading = false);
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? AppColors.darkPinkRed : Colors.grey.shade300,
                        width: isSelected ? 3 : 2,
                      ),
                    ),
                    child: ClipOval(
                      child: avatar.imagePath.endsWith('.svg')
                          ? SvgPicture.asset(
                              avatar.imagePath,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              avatar.imagePath,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Future<void> _linkGoogleAccount() async {
    final loc = AppLocalizations.of(context);
    setState(() => _isLoading = true);
    
    try {
      final user = _authService.currentUser;
      if (user == null) {
        _showError(loc.error);
        return;
      }
      
      print('🔗 Google bilan ulanish boshlandi...');
      
      // Link existing account with Google
      final googleCredential = await _authService.linkWithGoogle();
      
      if (googleCredential == null) {
        print('⚠️ Google Sign In bekor qilindi');
        _showError(loc.googleLinkCancelled);
        return;
      }
      
      // Reload user to get updated provider data
      await user.reload();
      await _loadUserData();
      
      _showSuccess(loc.googleLinkSuccess);
      
    } catch (e) {
      print('❌ Google bilan ulanishda xatolik: $e');
      
      String errorMessage = loc.googleLinkError;
      if (e.toString().contains('account-exists-with-different-credential')) {
        errorMessage = loc.accountExistsWithDifferentCredential;
      } else if (e.toString().contains('credential-already-in-use')) {
        errorMessage = loc.credentialAlreadyInUse;
      } else {
        errorMessage = '${loc.error}: $e';
      }
      
      _showError(errorMessage);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _signOut() async {
    final loc = AppLocalizations.of(context);
    
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(loc.logout),
        content: Text(loc.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(loc.no),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
            ),
            child: Text(loc.yesLogout),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _authService.signOut();
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const SignInScreen()),
          (route) => false,
        );
      }
    }
  }

  // ============ UTILITY FUNCTIONS ============

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade400,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showSuccess(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green.shade400,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ============ HELPER FUNCTIONS ============

  String _getLanguageName(String code) {
    switch (code) {
      case 'uz':
        return 'O\'zbekcha';
      case 'ru':
        return 'Русский';
      case 'en':
        return 'English';
      default:
        return 'O\'zbekcha';
    }
  }

  String _getThemeName(String theme) {
    final loc = AppLocalizations.of(context);
    switch (theme) {
      case 'light':
        return loc.lightTheme;
      case 'dark':
        return loc.darkTheme;
      case 'system':
        return loc.systemTheme;
      default:
        return loc.systemTheme;
    }
  }
}
