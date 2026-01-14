import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apk/utils/constants.dart';

/// Public profil ma'lumotlari - boshqa foydalanuvchilar ko'radigan
class PublicProfile {
  final String userId;
  final String username;
  final String avatarUrl;
  final DateTime lastUpdated;

  PublicProfile({
    required this.userId,
    required this.username,
    required this.avatarUrl,
    required this.lastUpdated,
  });

  /// Firestore'dan o'qish
  factory PublicProfile.fromFirestore(Map<String, dynamic> data, String id) {
    return PublicProfile(
      userId: id,
      username: data['username'] ?? 'Unknown',
      avatarUrl: data['avatarUrl'] ?? 'assets/default_avatar.png',
      lastUpdated: (data['lastUpdated'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  /// Firestore'ga yozish
  Map<String, dynamic> toFirestore() {
    return {
      'username': username,
      'avatarUrl': avatarUrl,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
    };
  }
}

/// Public profil servisi
class PublicProfileService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Public profilni yaratish/yangilash
  Future<void> updatePublicProfile({
    required String userId,
    required String username,
    required String avatarUrl,
  }) async {
    try {
      final profile = PublicProfile(
        userId: userId,
        username: username,
        avatarUrl: avatarUrl,
        lastUpdated: DateTime.now(),
      );

      await _firestore
          .collection('publicProfiles')
          .doc(userId)
          .set(profile.toFirestore());

      print('✅ Public profil yangilandi: $username');
    } catch (e) {
      print('❌ Public profil yangilashda xato: $e');
      throw Exception('Public profil yangilashda xato: $e');
    }
  }

  /// Public profilni olish
  Future<PublicProfile?> getPublicProfile(String userId) async {
    try {
      final doc = await _firestore
          .collection('publicProfiles')
          .doc(userId)
          .get();

      if (doc.exists) {
        return PublicProfile.fromFirestore(doc.data()!, userId);
      }
      return null;
    } catch (e) {
      print('❌ Public profilni olishda xato: $e');
      return null;
    }
  }

  /// Ko'p public profillarni olish (leaderboard uchun)
  Future<Map<String, PublicProfile>> getMultiplePublicProfiles(List<String> userIds) async {
    try {
      final profiles = <String, PublicProfile>{};
      
      // Batch query (to'plab olish)
      for (var userId in userIds) {
        final profile = await getPublicProfile(userId);
        if (profile != null) {
          profiles[userId] = profile;
        }
      }

      return profiles;
    } catch (e) {
      print('❌ Ko\'p profillarni olishda xato: $e');
      return {};
    }
  }

  /// Stream - real-time public profil
  Stream<PublicProfile?> streamPublicProfile(String userId) {
    return _firestore
        .collection('publicProfiles')
        .doc(userId)
        .snapshots()
        .map((doc) {
      if (doc.exists) {
        return PublicProfile.fromFirestore(doc.data()!, userId);
      }
      return null;
    });
  }
}
