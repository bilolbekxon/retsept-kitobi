import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:apk/features/auth/services/auth_service.dart';
import 'package:apk/screens/main_screen.dart';
import 'package:apk/features/auth/widgets/auth_background.dart';
import 'package:apk/utils/locale_provider.dart';
import 'package:apk/utils/app_localizations.dart';
import 'package:apk/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _usernameController = TextEditingController();
  final _authService = AuthService();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  late AnimationController _animationController;
  String _selectedLanguage = 'uz'; // Default til

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();
    
    // Joriy tilni olish
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final localeProvider = Provider.of<LocaleProvider>(context, listen: false);
      setState(() {
        _selectedLanguage = localeProvider.locale.languageCode;
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final loc = AppLocalizations.of(context);
    
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        // Tilni saqlash
        final localeProvider = Provider.of<LocaleProvider>(context, listen: false);
        await localeProvider.setLocale(_selectedLanguage);
        
        await _authService.signUpWithEmailPassword(
          _emailController.text.trim(),
          _passwordController.text,
          username: _usernameController.text.trim(),
        );
        
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainScreen()),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${loc.error}: $e'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      body: AuthBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: FadeTransition(
                opacity: _animationController,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    Hero(
                      tag: 'app_logo',
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.restaurant_menu,
                          size: 60,
                          color: AppColors.darkPinkRed,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // Title
                    Text(
                      loc.signUp,
                      style: GoogleFonts.tapestry(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Retseptlar Kitobi',
                      style: GoogleFonts.tapestry(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // Form Card
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1a1a2e) : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            // Til tanlash
                            _buildLanguageSelector(loc, isDark),
                            const SizedBox(height: 20),
                            
                            // Username
                            TextFormField(
                              controller: _usernameController,
                              decoration: InputDecoration(
                                labelText: loc.newUsername,
                                prefixIcon: const Icon(Icons.person, color: AppColors.darkPinkRed),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade100,
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return loc.usernameEmpty;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            
                            // Email
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                labelText: loc.email,
                                prefixIcon: const Icon(Icons.email, color: AppColors.darkPinkRed),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade100,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return loc.enterEmail;
                                }
                                if (!value.contains('@')) {
                                  return loc.invalidEmail;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            
                            // Password
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                labelText: loc.password,
                                prefixIcon: const Icon(Icons.lock, color: AppColors.darkPinkRed),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() => _obscurePassword = !_obscurePassword);
                                  },
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade100,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return loc.enterPassword;
                                }
                                if (value.length < 6) {
                                  return loc.passwordTooShort;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            
                            // Confirm Password
                            TextFormField(
                              controller: _confirmPasswordController,
                              obscureText: _obscureConfirmPassword,
                              decoration: InputDecoration(
                                labelText: loc.confirmPassword,
                                prefixIcon: const Icon(Icons.lock_outline, color: AppColors.darkPinkRed),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscureConfirmPassword ? Icons.visibility : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() => _obscureConfirmPassword = !_obscureConfirmPassword);
                                  },
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade100,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return loc.confirmPasswordHint;
                                }
                                if (value != _passwordController.text) {
                                  return loc.passwordsDontMatch;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 24),
                            
                            // Sign Up Button
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [AppColors.darkPinkRed, AppColors.darkPurple],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ElevatedButton(
                                  onPressed: _isLoading ? null : _signUp,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: _isLoading
                                      ? const CircularProgressIndicator(color: Colors.white)
                                      : Text(
                                          loc.signUp,
                                          style: GoogleFonts.tapestry(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Already have account
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          loc.alreadyHaveAccount,
                          style: GoogleFonts.tapestry(color: Colors.white),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            loc.login,
                            style: GoogleFonts.tapestry(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageSelector(AppLocalizations loc, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [
                  const Color(0xFF2a2a3e),
                  AppColors.darkPinkRed.withOpacity(0.2),
                ]
              : [
                  const Color(0xFFFFE5F0),
                  const Color(0xFFFFD0E5),
                ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.darkPinkRed.withOpacity(0.5),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.darkPinkRed, AppColors.darkPurple],
                  ),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.darkPinkRed.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.language, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                loc.language,
                style: GoogleFonts.tapestry(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : AppColors.darkPinkRed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildLanguageChip('uz', '🇺🇿 O\'zbekcha', isDark),
              const SizedBox(width: 8),
              _buildLanguageChip('ru', '🇷🇺 Русский', isDark),
              const SizedBox(width: 8),
              _buildLanguageChip('en', '🇬🇧 English', isDark),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageChip(String code, String label, bool isDark) {
    final isSelected = _selectedLanguage == code;
    
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => _selectedLanguage = code);
          // Darhol tilni o'zgartirish (preview uchun)
          final localeProvider = Provider.of<LocaleProvider>(context, listen: false);
          localeProvider.setLocale(code);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
                    colors: [AppColors.darkPinkRed, AppColors.darkPurple],
                  )
                : null,
            color: isSelected ? null : (isDark ? const Color(0xFF1a1a2e) : Colors.white),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected 
                  ? Colors.transparent 
                  : (isDark ? Colors.grey.shade700 : AppColors.darkPinkRed.withOpacity(0.3)),
              width: isSelected ? 0 : 1.5,
            ),
            boxShadow: isSelected ? [
              BoxShadow(
                color: AppColors.darkPinkRed.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ] : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.tapestry(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.white : (isDark ? Colors.white70 : AppColors.darkPinkRed),
            ),
          ),
        ),
      ),
    );
  }
}
