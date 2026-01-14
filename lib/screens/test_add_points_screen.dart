import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/core/services/rating_service.dart';
import 'package:apk/features/auth/services/auth_service.dart';
import 'package:apk/core/services/settings_service.dart';

/// Test uchun - ball qo'shish ekrani
class TestAddPointsScreen extends StatefulWidget {
  const TestAddPointsScreen({Key? key}) : super(key: key);

  @override
  State<TestAddPointsScreen> createState() => _TestAddPointsScreenState();
}

class _TestAddPointsScreenState extends State<TestAddPointsScreen> {
  final _pointsController = TextEditingController(text: '1000');
  final _ratingService = RatingService();
  final _authService = AuthService();
  final _settingsService = SettingsService();
  bool _isLoading = false;

  @override
  void dispose() {
    _pointsController.dispose();
    super.dispose();
  }

  Future<void> _addPoints() async {
    final points = int.tryParse(_pointsController.text) ?? 0;
    if (points <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Iltimos to\'g\'ri ball kiriting'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final userId = _authService.currentUser?.uid;
      if (userId != null) {
        final profile = await _settingsService.getUserProfile(userId);
        
        if (profile != null) {
          // Har 100 ball uchun 1 retsept sifatida qo'shamiz
          final timesToAdd = (points / 100).ceil();
          
          for (int i = 0; i < timesToAdd; i++) {
            await _ratingService.addRecipePoints(
              userId,
              profile.username,
              profile.avatarUrl,
            );
          }
          
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('✅ +$points ball qo\'shildi!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context);
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Xatolik: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test - Ball Qo\'shish'),
        backgroundColor: isDark ? const Color(0xFF1a1a2e) : const Color(0xFFFF69B4),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.leaderboard,
              size: 100,
              color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
            ),
            const SizedBox(height: 40),
            
            Text(
              'O\'z ballingizni ko\'paytiring',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.grey.shade800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Test maqsadida ball qo\'shish',
              style: TextStyle(
                fontSize: 14,
                color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 40),
            
            TextField(
              controller: _pointsController,
              keyboardType: TextInputType.number,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.grey.shade800,
              ),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                labelText: 'Ball miqdori',
                suffixText: 'ball',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                filled: true,
                fillColor: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade100,
              ),
            ),
            const SizedBox(height: 24),
            
            SizedBox(
              width: double.infinity,
              height: 56,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [const Color(0xFFe94560), const Color(0xFFff6b9d)]
                        : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _addPoints,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'Ball Qo\'shish',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade300),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.orange.shade700),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Diqqat: Bu faqat test maqsadida. Haqiqiy ball retsept qo\'shishda beriladi.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.orange.shade900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
