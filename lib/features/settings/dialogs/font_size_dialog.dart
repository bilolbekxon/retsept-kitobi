import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_fonts/google_fonts.dart';
/// Shrift hajmi tanlash dialogi
class FontSizeDialog extends StatelessWidget {
  final double currentFontSize;
  final String currentLanguage;
  final Function(double) onFontSizeSelected;

  const FontSizeDialog({
    Key? key,
    required this.currentFontSize,
    required this.currentLanguage,
    required this.onFontSizeSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Hardcode tarjimalar
    final title = currentLanguage == 'uz'
        ? 'Shrift hajmi'
        : currentLanguage == 'ru'
            ? 'Размер шрифта'
            : 'Font Size';
    
    final small = currentLanguage == 'uz'
        ? 'Kichik'
        : currentLanguage == 'ru'
            ? 'Маленький'
            : 'Small';
    
    final medium = currentLanguage == 'uz'
        ? 'O\'rta'
        : currentLanguage == 'ru'
            ? 'Средний'
            : 'Medium';
    
    final large = currentLanguage == 'uz'
        ? 'Katta'
        : currentLanguage == 'ru'
            ? 'Большой'
            : 'Large';
    
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: Text(
        title,
        style: GoogleFonts.tapestry(
          color: Colors.grey.shade800,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildFontSizeOption(
            context: context,
            size: 14.0,
            name: small,
          ),
          _buildFontSizeOption(
            context: context,
            size: 16.0,
            name: medium,
          ),
          _buildFontSizeOption(
            context: context,
            size: 18.0,
            name: large,
          ),
        ],
      ),
    );
  }

  Widget _buildFontSizeOption({
    required BuildContext context,
    required double size,
    required String name,
  }) {
    final isSelected = currentFontSize == size;
    
    return ListTile(
      title: Text(
        name,
        style: GoogleFonts.tapestry(
          fontSize: size,
          color: Colors.grey.shade800,
        ),
      ),
      trailing: isSelected 
          ? const Icon(Icons.check, color: Colors.green) 
          : null,
      onTap: () {
        Navigator.pop(context);
        onFontSizeSelected(size);
      },
    );
  }
}

/// Yordamchi funksiya
Future<void> showFontSizeDialog({
  required BuildContext context,
  required double currentFontSize,
  required String currentLanguage,
  required Function(double) onFontSizeSelected,
}) {
  return showDialog(
    context: context,
    builder: (context) => FontSizeDialog(
      currentFontSize: currentFontSize,
      currentLanguage: currentLanguage,
      onFontSizeSelected: onFontSizeSelected,
    ),
  );
}
