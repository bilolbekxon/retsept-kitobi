import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/config/theme/app_gradients.dart';

/// Auth sahifalari uchun gradient fon
/// (Login, SignUp, va boshqa auth sahifalar)
class AuthBackground extends StatelessWidget {
  final Widget child;

  const AuthBackground({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        gradient: isDark 
            ? AppGradients.primaryDark 
            : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFF69B4),  // Hot pink
                  Color(0xFFFF1493),  // Deep pink
                  Color(0xFFFF69B4),  // Hot pink
                ],
              ),
      ),
      child: child,
    );
  }
}
