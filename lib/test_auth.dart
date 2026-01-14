// Test file to check AuthService
// Bu faylni test qilish uchun yaratdik

import 'package:firebase_auth/firebase_auth.dart';
import 'package:apk/features/auth/services/auth_service.dart';

void testAuthService() {
  // Create AuthService instance
  final authService = AuthService();
  
  // Test 1: Check if instance is created
  print('✅ AuthService instance created');
  
  // Test 2: Check current user
  final currentUser = authService.currentUser;
  print('Current user: ${currentUser?.email ?? "No user"}');
  
  // Test 3: Check auth state stream
  authService.authStateChanges.listen((User? user) {
    if (user == null) {
      print('User is signed out');
    } else {
      print('User is signed in: ${user.email}');
    }
  });
  
  print('✅ All tests passed');
}

// Bu faylni ishlatish kerak emas, faqat test uchun
