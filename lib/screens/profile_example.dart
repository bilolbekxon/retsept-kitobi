import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'avatar_selector.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profil'),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Avatarni bosing',
              style: GoogleFonts.tapestry(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Avatar Selector widgetini chaqirish
            const AvatarSelector(),
            const SizedBox(height: 20),
            Text(
              'Avatar tanlash uchun yuqoridagi rasmni bosing',
              style: GoogleFonts.tapestry(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
