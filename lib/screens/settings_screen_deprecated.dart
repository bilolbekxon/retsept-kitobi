import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:apk/features/profile/models/user_settings.dart';
import 'package:apk/features/profile/models/user_profile.dart';
import 'package:apk/core/services/settings_service.dart';
import 'package:apk/features/auth/services/auth_service.dart';
import 'package:apk/features/profile/models/avatar_option.dart';
import 'package:apk/features/auth/login/signin_screen.dart';
import 'package:google_fonts/google_fonts.dart';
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
  UserSettings? _currentSettings;
  UserProfile? _currentProfile;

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
        final settings = await _settingsService.getUserSettings(userId);
        final profile = await _settingsService.getUserProfile(userId);
        
        setState(() {
          _currentSettings = settings;
          _currentProfile = profile;
          _usernameController.text = profile?.username ?? '';
        });
      } catch (e) {
        _showError('Ma\'lumotlarni yuklashda xato: $e');
      }
    }
  }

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

  Future<void> _changeLanguage(String language) async {
    setState(() => _isLoading = true);
    try {
      final userId = _authService.currentUser?.uid;
      if (userId != null) {
        await _settingsService.updateLanguage(userId, language);
        await _loadUserData();
        _showSuccess('Til o\'zgartirildi');
      }
    } catch (e) {
      _showError('Xatolik: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _changeTheme(String theme) async {
    setState(() => _isLoading = true);
    try {
      final userId = _authService.currentUser?.uid;
      if (userId != null) {
        await _settingsService.updateTheme(userId, theme);
        await _loadUserData();
        _showSuccess('Tema o\'zgartirildi');
      }
    } catch (e) {
      _showError('Xatolik: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _toggleNotifications(bool value) async {
    setState(() => _isLoading = true);
    try {
      final userId = _authService.currentUser?.uid;
      if (userId != null) {
        await _settingsService.toggleNotifications(userId, value);
        await _loadUserData();
        _showSuccess('Bildirishnomalar ${value ? 'yoqildi' : 'o\'chirildi'}');
      }
    } catch (e) {
      _showError('Xatolik: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _changeFontSize(double fontSize) async {
    setState(() => _isLoading = true);
    try {
      final userId = _authService.currentUser?.uid;
      if (userId != null) {
        await _settingsService.updateFontSize(userId, fontSize);
        await _loadUserData();
      }
    } catch (e) {
      _showError('Xatolik: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updateUsername() async {
    final newUsername = _usernameController.text.trim();
    if (newUsername.isEmpty) {
      _showError('Username bo\'sh bo\'lishi mumkin emas');
      return;
    }

    setState(() => _isLoading = true);
    try {
      final userId = _authService.currentUser?.uid;
      if (userId != null) {
        await _settingsService.updateUsername(userId, newUsername);
        await _loadUserData();
        _showSuccess('Username o\'zgartirildi');
        Navigator.pop(context);
      }
    } catch (e) {
      _showError('Xatolik: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showEditUsernameDialog() {
    _usernameController.text = _currentProfile?.username ?? '';
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Username o\'zgartirish',
          style: GoogleFonts.tapestry(
            color: Colors.grey.shade800,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: _usernameController,
          style: GoogleFonts.tapestry(color: Colors.grey.shade800),
          decoration: InputDecoration(
            labelText: 'Yangi username',
            labelStyle: GoogleFonts.tapestry(color: Colors.grey.shade600),
            prefixIcon: Icon(Icons.person, color: Colors.orange.shade400),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.orange.shade400, width: 2),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Bekor qilish',
              style: GoogleFonts.tapestry(color: Colors.grey.shade600),
            ),
          ),
          ElevatedButton(
            onPressed: _updateUsername,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange.shade400,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text('Saqlash'),
          ),
        ],
      ),
    );
  }

  void _showAvatarPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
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
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Avatar tanlash',
              style: GoogleFonts.tapestry(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade800,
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
                        _showSuccess('Avatar o\'zgartirildi');
                      }
                    } catch (e) {
                      _showError('Xatolik: $e');
                    } finally {
                      setState(() => _isLoading = false);
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.orange.shade400 : Colors.grey.shade300,
                        width: isSelected ? 3 : 2,
                      ),
                    ),
                    child: CircleAvatar(
                      backgroundImage: AssetImage(avatar.imagePath),
                      backgroundColor: Colors.grey.shade200,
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

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Chiqish',
          style: GoogleFonts.tapestry(
            color: Colors.grey.shade800,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Haqiqatan ham chiqmoqchimisiz?',
          style: GoogleFonts.tapestry(color: Colors.grey.shade700),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Yo\'q',
              style: GoogleFonts.tapestry(color: Colors.grey.shade600),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text('Ha, chiqish'),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple.shade50,
              Colors.white,
              Colors.orange.shade50,
            ],
          ),
        ),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple.shade400, Colors.pink.shade400],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.settings,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sozlamalar',
                                  style: GoogleFonts.tapestry(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                 SizedBox(height: 4),
                                 Text(
                                  'Profilingizni sozlang',
                                  style: GoogleFonts.tapestry(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Profile Card
                      GestureDetector(
                        onTap: _showAvatarPicker,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 35,
                                    backgroundImage: _currentProfile?.avatarUrl != null
                                      ? (_currentProfile!.avatarUrl.startsWith('http')
                                          ? NetworkImage(_currentProfile!.avatarUrl)
                                          : AssetImage(_currentProfile!.avatarUrl))
                                      : const AssetImage('assets/default_avatar.png') as ImageProvider,
                                    backgroundColor: Colors.white,
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.camera_alt,
                                        size: 16,
                                        color: Colors.purple.shade400,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _currentProfile?.username ?? 'Foydalanuvchi',
                                      style: GoogleFonts.tapestry(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _currentProfile?.email ?? 'email@example.com',
                                      style: GoogleFonts.tapestry(
                                        fontSize: 14,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: _showEditUsernameDialog,
                                icon: const Icon(Icons.edit, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _buildSectionTitle('Ilova sozlamalari'),
                      const SizedBox(height: 12),
                      _buildSettingCard(
                        icon: Icons.language,
                        title: 'Til',
                        subtitle: _getLanguageName(_currentSettings?.language ?? 'uz'),
                        onTap: () => _showLanguageDialog(),
                        gradient: [Colors.blue.shade400, Colors.blue.shade600],
                      ),
                      const SizedBox(height: 12),
                      _buildSettingCard(
                        icon: Icons.palette,
                        title: 'Tema',
                        subtitle: _getThemeName(_currentSettings?.theme ?? 'system'),
                        onTap: () => _showThemeDialog(),
                        gradient: [Colors.purple.shade400, Colors.purple.shade600],
                      ),
                      const SizedBox(height: 12),
                      _buildSettingCard(
                        icon: Icons.format_size,
                        title: 'Shrift hajmi',
                        subtitle: '${_currentSettings?.fontSize ?? 16.0}',
                        onTap: () => _showFontSizeDialog(),
                        gradient: [Colors.orange.shade400, Colors.orange.shade600],
                      ),
                      const SizedBox(height: 12),
                      _buildSwitchCard(
                        icon: Icons.notifications,
                        title: 'Bildirishnomalar',
                        subtitle: 'Push bildirishnomalarni yoqish',
                        value: _currentSettings?.notifications ?? true,
                        onChanged: _toggleNotifications,
                        gradient: [Colors.green.shade400, Colors.green.shade600],
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Hisob'),
                      const SizedBox(height: 12),
                      _buildSettingCard(
                        icon: Icons.logout,
                        title: 'Chiqish',
                        subtitle: 'Hisobdan chiqish',
                        onTap: _signOut,
                        gradient: [Colors.red.shade400, Colors.red.shade600],
                        isDestructive: true,
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        title,
        style: GoogleFonts.tapestry(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }

  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required List<Color> gradient,
    bool isDestructive = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradient),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded( 
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.tapestry(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDestructive ? Colors.red.shade600 : Colors.grey.shade800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: GoogleFonts.tapestry(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    required List<Color> gradient,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: gradient),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.tapestry(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.tapestry(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: gradient[0],
            ),
          ],
        ),
      ),
    );
  }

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
    switch (theme) {
      case 'light':
        return 'Yorug\'';
      case 'dark':
        return 'Qorong\'u';
      case 'system':
        return 'Sistema';
      default:
        return 'Sistema';
    }
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Til tanlash',
          style: GoogleFonts.tapestry(
            color: Colors.grey.shade800,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption('uz', 'O\'zbekcha', '🇺🇿'),
            _buildLanguageOption('ru', 'Русский', '🇷🇺'),
            _buildLanguageOption('en', 'English', '🇬🇧'),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(String code, String name, String flag) {
    final isSelected = _currentSettings?.language == code;
    return ListTile(
      leading: Text(flag, style: GoogleFonts.tapestry(fontSize: 24)),
      title: Text(
        name,
        style: GoogleFonts.tapestry(color: Colors.grey.shade800),
      ),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.green) : null,
      onTap: () {
        Navigator.pop(context);
        _changeLanguage(code);
      },
    );
  }

  void _showThemeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Tema tanlash',
          style: GoogleFonts.tapestry(
            color: Colors.grey.shade800,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildThemeOption('light', 'Yorug\'', Icons.light_mode),
            _buildThemeOption('dark', 'Qorong\'u', Icons.dark_mode),
            _buildThemeOption('system', 'Sistema', Icons.settings_system_daydream),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeOption(String theme, String name, IconData icon) {
    final isSelected = _currentSettings?.theme == theme;
    return ListTile(
      leading: Icon(icon, color: Colors.grey.shade700),
      title: Text(
        name,
        style: GoogleFonts.tapestry(color: Colors.grey.shade800),
      ),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.green) : null,
      onTap: () {
        Navigator.pop(context);
        _changeTheme(theme);
      },
    );
  }

  void _showFontSizeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Shrift hajmi',
          style: GoogleFonts.tapestry(
            color: Colors.grey.shade800,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildFontSizeOption(14.0, 'Kichik'),
            _buildFontSizeOption(16.0, 'O\'rta'),
            _buildFontSizeOption(18.0, 'Katta'),
          ],
        ),
      ),
    );
  }

  Widget _buildFontSizeOption(double size, String name) {
    final isSelected = _currentSettings?.fontSize == size;
    return ListTile(
      title: Text(
        name,
        style: GoogleFonts.tapestry(
          fontSize: size,
          color: Colors.grey.shade800,
        ),
      ),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.green) : null,
      onTap: () {
        Navigator.pop(context);
        _changeFontSize(size);
      },
    );
  }
}
