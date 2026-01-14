import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tema tanlash dialogi
class ThemeDialog extends StatelessWidget {
  final String currentTheme;
  final String currentLanguage; // Til qo'shamiz
  final Function(String) onThemeSelected;

  const ThemeDialog({
    Key? key,
    required this.currentTheme,
    required this.currentLanguage,
    required this.onThemeSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Hardcode qilamiz
    final themeTitle = currentLanguage == 'uz'
        ? 'Tema'
        : currentLanguage == 'ru'
            ? 'Тема'
            : 'Theme';
    
    final lightThemeText = currentLanguage == 'uz'
        ? 'Yorug\''
        : currentLanguage == 'ru'
            ? 'Светлая'
            : 'Light';
    
    final darkThemeText = currentLanguage == 'uz'
        ? 'Qorong\'u'
        : currentLanguage == 'ru'
            ? 'Темная'
            : 'Dark';
    
    final systemThemeText = currentLanguage == 'uz'
        ? 'Tizim'
        : currentLanguage == 'ru'
            ? 'Системная'
            : 'System';
    
    return AlertDialog(
      title: Text(themeTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildThemeOption(
            context: context,
            theme: 'light',
            name: lightThemeText,
            icon: Icons.light_mode,
          ),
          _buildThemeOption(
            context: context,
            theme: 'dark',
            name: darkThemeText,
            icon: Icons.dark_mode,
          ),
          _buildThemeOption(
            context: context,
            theme: 'system',
            name: systemThemeText,
            icon: Icons.settings_system_daydream,
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption({
    required BuildContext context,
    required String theme,
    required String name,
    required IconData icon,
  }) {
    final isSelected = currentTheme == theme;
    final textColor = Theme.of(context).textTheme.bodyLarge!.color!;
    
    return ListTile(
      leading: Icon(icon, color: textColor.withOpacity(0.7)),
      title: Text(name),
      trailing: isSelected 
          ? const Icon(Icons.check, color: Colors.green) 
          : null,
      onTap: () {
        Navigator.pop(context);
        onThemeSelected(theme);
      },
    );
  }
}

/// Yordamchi funksiya
Future<void> showThemeDialog({
  required BuildContext context,
  required String currentTheme,
  required String currentLanguage,
  required Function(String) onThemeSelected,
}) {
  return showDialog(
    context: context,
    builder: (context) => ThemeDialog(
      currentTheme: currentTheme,
      currentLanguage: currentLanguage,
      onThemeSelected: onThemeSelected,
    ),
  );
}
