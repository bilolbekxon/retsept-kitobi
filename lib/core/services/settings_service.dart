import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apk/features/profile/models/user_settings.dart';
import 'package:apk/features/profile/models/user_profile.dart';
import 'package:apk/utils/constants.dart';
import 'package:apk/core/services/public_profile_service.dart';

/// Sozlamalar servisi - Firebase bilan ishlash
class SettingsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final PublicProfileService _publicProfileService = PublicProfileService();

  /// Foydalanuvchi sozlamalarini olish
  Future<UserSettings> getUserSettings(String userId) async {
    try {
      print('📥 Sozlamalarni yuklash: $userId');
      
      // Avval asosiy document'dan tekshiramiz
      final userDoc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();

      if (userDoc.exists) {
        final data = userDoc.data()!;
        
        // Agar sozlamalar mavjud bo'lsa
        if (data.containsKey('language') || 
            data.containsKey('theme') || 
            data.containsKey('fontSize')) {
          print('✅ Sozlamalar topildi');
          return UserSettings.fromFirestore(data, userId);
        }
      }
      
      // Agar sozlamalar yo'q bo'lsa, default yaratamiz
      print('⚠️ Sozlamalar topilmadi, default yaratilmoqda');
      final defaultSettings = UserSettings.defaultSettings(userId);
      await saveUserSettings(defaultSettings);
      return defaultSettings;
    } catch (e) {
      print('❌ Sozlamalarni olishda xato: $e');
      throw Exception('Sozlamalarni olishda xato: $e');
    }
  }

  /// Sozlamalarni saqlash (user document'ga)
  Future<void> saveUserSettings(UserSettings settings) async {
    try {
      print('💾 Sozlamalarni saqlash: ${settings.userId}');
      
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(settings.userId)
          .set(settings.toFirestore(), SetOptions(merge: true));
      
      print('✅ Sozlamalar saqlandi');
    } catch (e) {
      print('❌ Sozlamalarni saqlashda xato: $e');
      throw Exception('Sozlamalarni saqlashda xato: $e');
    }
  }

  /// Foydalanuvchi profilini olish
  Future<UserProfile?> getUserProfile(String userId) async {
    try {
      print('📥 Profilni yuklash: $userId');
      
      final profileDoc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();

      if (profileDoc.exists) {
        print('✅ Profil topildi');
        return UserProfile.fromFirestore(profileDoc.data()!, userId);
      }
      
      print('⚠️ Profil topilmadi');
      return null;
    } catch (e) {
      print('❌ Profilni olishda xato: $e');
      throw Exception('Profilni olishda xato: $e');
    }
  }

  /// Profilni yangilash
  Future<void> updateUserProfile(UserProfile profile) async {
    try {
      print('💾 Profilni yangilash: ${profile.id}');
      
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(profile.id)
          .set(profile.toFirestore(), SetOptions(merge: true));
      
      print('✅ Profil yangilandi');
    } catch (e) {
      print('❌ Profilni yangilashda xato: $e');
      throw Exception('Profilni yangilashda xato: $e');
    }
  }

  /// Username o'zgartirish
  Future<void> updateUsername(String userId, String newUsername) async {
    try {
      print('✏️ Username o\'zgartirish: $userId -> $newUsername');
      
      final profile = await getUserProfile(userId);
      if (profile != null) {
        final updatedProfile = profile.copyWith(
          username: newUsername,
          updatedAt: DateTime.now(),
        );
        await updateUserProfile(updatedProfile);

        // Reytingdagi username'ni ham yangilash
        try {
          await _firestore
              .collection(AppConstants.ratingsCollection)
              .doc(userId)
              .update({'username': newUsername});
          print('✅ Rating username yangilandi');
        } catch (e) {
          print('⚠️ Rating username yangilanmadi (balki hali yo\'q): $e');
        }

        // Public profile'ni ham yangilash
        try {
          await _publicProfileService.updatePublicProfile(
            userId: userId,
            username: newUsername,
            avatarUrl: profile.avatarUrl,
          );
          print('✅ Public profile username yangilandi');
        } catch (e) {
          print('⚠️ Public profile yangilanmadi: $e');
        }
        
        print('✅ Username o\'zgartirildi');
      }
    } catch (e) {
      print('❌ Username o\'zgartirishda xato: $e');
      throw Exception('Username o\'zgartirishda xato: $e');
    }
  }

  /// Avatar o'zgartirish
  Future<void> updateAvatar(String userId, String newAvatarUrl) async {
    try {
      print('🖼️ Avatar o\'zgartirish: $userId -> $newAvatarUrl');
      
      final profile = await getUserProfile(userId);
      if (profile != null) {
        final updatedProfile = profile.copyWith(
          avatarUrl: newAvatarUrl,
          updatedAt: DateTime.now(),
        );
        await updateUserProfile(updatedProfile);

        // Reytingdagi avatar'ni ham yangilash
        try {
          await _firestore
              .collection(AppConstants.ratingsCollection)
              .doc(userId)
              .update({'avatarUrl': newAvatarUrl});
          print('✅ Rating avatar yangilandi');
        } catch (e) {
          print('⚠️ Rating avatar yangilanmadi (balki hali yo\'q): $e');
        }

        // Public profile'ni ham yangilash
        try {
          await _publicProfileService.updatePublicProfile(
            userId: userId,
            username: profile.username,
            avatarUrl: newAvatarUrl,
          );
          print('✅ Public profile avatar yangilandi');
        } catch (e) {
          print('⚠️ Public profile yangilanmadi: $e');
        }
        
        print('✅ Avatar o\'zgartirildi');
      }
    } catch (e) {
      print('❌ Avatar o\'zgartirishda xato: $e');
      throw Exception('Avatar o\'zgartirishda xato: $e');
    }
  }

  /// Email o'zgartirish (Firebase Auth bilan birga)
  Future<void> updateEmail(String userId, String newEmail) async {
    try {
      print('📧 Email o\'zgartirish: $userId -> $newEmail');
      
      final profile = await getUserProfile(userId);
      if (profile != null) {
        final updatedProfile = profile.copyWith(
          email: newEmail,
          updatedAt: DateTime.now(),
        );
        await updateUserProfile(updatedProfile);
        print('✅ Email o\'zgartirildi');
      }
    } catch (e) {
      print('❌ Email o\'zgartirishda xato: $e');
      throw Exception('Email o\'zgartirishda xato: $e');
    }
  }

  /// Tilni o'zgartirish
  Future<void> updateLanguage(String userId, String language) async {
    try {
      print('🌍 Tilni o\'zgartirish: $userId -> $language');
      
      final settings = await getUserSettings(userId);
      final updatedSettings = settings.copyWith(language: language);
      await saveUserSettings(updatedSettings);
      
      print('✅ Til o\'zgartirildi: $language');
    } catch (e) {
      print('❌ Tilni o\'zgartirishda xato: $e');
      throw Exception('Tilni o\'zgartirishda xato: $e');
    }
  }

  /// Theme o'zgartirish
  Future<void> updateTheme(String userId, String theme) async {
    try {
      print('🎨 Theme o\'zgartirish: $userId -> $theme');
      
      final settings = await getUserSettings(userId);
      final updatedSettings = settings.copyWith(theme: theme);
      await saveUserSettings(updatedSettings);
      
      print('✅ Theme o\'zgartirildi: $theme');
    } catch (e) {
      print('❌ Theme o\'zgartirishda xato: $e');
      throw Exception('Theme o\'zgartirishda xato: $e');
    }
  }



  /// Bildirishnomalarni yoqish/o'chirish
  Future<void> toggleNotifications(String userId, bool enabled) async {
    try {
      print('🔔 Bildirishnomalar o\'zgartirish: $userId -> $enabled');
      
      final settings = await getUserSettings(userId);
      final updatedSettings = settings.copyWith(notifications: enabled);
      await saveUserSettings(updatedSettings);
      
      print('✅ Bildirishnomalar o\'zgartirildi: $enabled');
    } catch (e) {
      print('❌ Bildirishnomalarni o\'zgartirishda xato: $e');
      throw Exception('Bildirishnomalarni o\'zgartirishda xato: $e');
    }
  }

  Future<void> updateFontSize(String userId, double fontSize) async {}
}
