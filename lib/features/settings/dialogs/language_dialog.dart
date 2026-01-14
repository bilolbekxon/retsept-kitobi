import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/utils/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
/// Til tanlash dialogi
class LanguageDialog extends StatelessWidget {
  final String currentLanguage;
  final Function(String) onLanguageSelected;

  const LanguageDialog({
    Key? key,
    required this.currentLanguage,
    required this.onLanguageSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Hardcode qilamiz chunki dialog'da localization ishlamaydi
    final languageTitle = currentLanguage == 'uz'
        ? 'Til'
        : currentLanguage == 'ru'
            ? 'Язык'
            : 'Language';
    
    return AlertDialog(
      title: Text(languageTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildLanguageOption(
            context: context,
            code: 'uz',
            name: 'O\'zbekcha',
            flag: '🇺🇿',
          ),
          _buildLanguageOption(
            context: context,
            code: 'ru',
            name: 'Русский',
            flag: '🇷🇺',
          ),
          _buildLanguageOption(
            context: context,
            code: 'en',
            name: 'English',
            flag: '🇬🇧',
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required String code,
    required String name,
    required String flag,
  }) {
    final isSelected = currentLanguage == code;
    
    return ListTile(
      leading: Text(flag, style: GoogleFonts.tapestry(fontSize: 24)),
      title: Text(name),
      trailing: isSelected 
          ? const Icon(Icons.check, color: Colors.green) 
          : null,
      onTap: () {
        Navigator.pop(context);
        onLanguageSelected(code);
      },
    );
  }
}

/// Yordamchi funksiya - dialogni ko'rsatish
Future<void> showLanguageDialog({
  required BuildContext context,
  required String currentLanguage,
  required Function(String) onLanguageSelected,
}) {
  return showDialog(
    context: context,
    builder: (context) => LanguageDialog(
      currentLanguage: currentLanguage,
      onLanguageSelected: onLanguageSelected,
    ),
  );
}
