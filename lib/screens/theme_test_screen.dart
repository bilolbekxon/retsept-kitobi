// ============================================
// TEMA TEST KODI
// ============================================
// Bu kodni istalgan ekranga qo'shib
// temani tekshirishingiz mumkin
// ============================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:apk/utils/theme_provider.dart';

class ThemeTestScreen extends StatelessWidget {
  const ThemeTestScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Tema Testi'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Joriy tema
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Joriy Tema',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _getThemeName(themeProvider.currentThemeString),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isDark ? '🌙 Qorong\'u rejim' : '☀️ Yorqin rejim',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Rang namunalari
            Text(
              'Rang Namunalari',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            
            _buildColorSample(
              context,
              'Background',
              Theme.of(context).scaffoldBackgroundColor,
            ),
            _buildColorSample(
              context,
              'Card',
              Theme.of(context).cardTheme.color ?? Colors.grey,
            ),
            _buildColorSample(
              context,
              'Primary',
              Theme.of(context).colorScheme.primary,
            ),
            _buildColorSample(
              context,
              'Secondary',
              Theme.of(context).colorScheme.secondary,
            ),
            
            const SizedBox(height: 20),
            
            // Tema o'zgartirish tugmalari
            Text(
              'Temani O\'zgartirish',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            
            ElevatedButton(
              onPressed: () => themeProvider.setTheme('light'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text('☀️ Yorqin Tema'),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton(
              onPressed: () => themeProvider.setTheme('dark'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.grey.shade800,
              ),
              child: Text('🌙 Qorong\'u Tema'),
            ),
            const SizedBox(height: 8),
            
            ElevatedButton(
              onPressed: () => themeProvider.setTheme('system'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blueGrey,
              ),
              child: Text('📱 Tizim Temasi'),
            ),
            
            const SizedBox(height: 20),
            
            // Input test
            Text(
              'Input Maydoni',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            
            TextField(
              decoration: const InputDecoration(
                labelText: 'Test Input',
                hintText: 'Bu yerga yozing...',
                prefixIcon: Icon(Icons.edit),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Gradient test
            Text(
              'Gradient Test',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            
            Container(
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [
                          const Color(0xFF1a1a2e),
                          const Color(0xFF533483),
                          const Color(0xFFe94560),
                        ]
                      : [
                          const Color(0xFFe94560),
                          const Color(0xFFff6b9d),
                        ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child:  Center(
                child: Text(
                  'Gradient Container',
                  style: GoogleFonts.tapestry(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildColorSample(BuildContext context, String name, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  _colorToHex(color),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  String _getThemeName(String theme) {
    switch (theme) {
      case 'light':
        return 'Yorqin Tema';
      case 'dark':
        return 'Qorong\'u Tema';
      case 'system':
        return 'Tizim Temasi';
      default:
        return 'Noma\'lum';
    }
  }
  
  String _colorToHex(Color color) {
    return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
  }
}

// ============================================
// QANDAY ISHLATISH:
// ============================================
// 
// 1. Bu faylni lib/screens/theme_test_screen.dart
//    nomi bilan saqlang
//
// 2. Istalgan ekrandan ochish:
//    Navigator.push(
//      context,
//      MaterialPageRoute(
//        builder: (context) => ThemeTestScreen(),
//      ),
//    );
//
// 3. Yoki main_screen.dart ga floating button qo'shing:
//    floatingActionButton: FloatingActionButton(
//      onPressed: () {
//        Navigator.push(
//          context,
//          MaterialPageRoute(
//            builder: (context) => ThemeTestScreen(),
//          ),
//        );
//      },
//      child: Icon(Icons.palette),
//    )
//
// ============================================
