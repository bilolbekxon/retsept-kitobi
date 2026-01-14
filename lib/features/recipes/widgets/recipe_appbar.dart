import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/config/theme/app_gradients.dart';
import 'package:apk/config/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
/// Retsept sahifasi uchun gradient AppBar
class RecipeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;

  const RecipeAppBar({
    Key? key,
    required this.title,
    this.actions,
    this.leading,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppGradients.appBar,
      ),
      child: AppBar(
        title: Row(
          children: [
            const Icon(Icons.restaurant, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.tapestry(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        leading: leading,
        actions: actions,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

/// Retseptlar ro'yxati uchun fon
class RecipeBackground extends StatelessWidget {
  final Widget child;

  const RecipeBackground({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundCream,
      child: child,
    );
  }
}
