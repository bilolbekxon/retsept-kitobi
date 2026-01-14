import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apk/core/services/achievement_notification_service.dart';

/// Ball sistemasi xizmati
/// Turli xil harakatlar uchun ball beradi
class PointsService {
  static final PointsService _instance = PointsService._internal();
  factory PointsService() => _instance;
  PointsService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AchievementNotificationService _achievementNotification = 
      AchievementNotificationService();

  // Ball miqdorlari
  static const int POINTS_NEW_RECIPE = 100;
  static const int POINTS_LIKE_RECIPE = 5;
  static const int POINTS_ADD_COMMENT = 10;
  static const int POINTS_UPLOAD_IMAGE = 20;
  static const int POINTS_FIVE_STAR_RATING = 15;
  static const int POINTS_SHARE_RECIPE = 25;
  static const int POINTS_WEEKLY_TOP3 = 500;
  static const int POINTS_DAILY_STREAK = 50;
  static const int POINTS_EDIT_RECIPE = 20;
  static const int POINTS_INVITE_FRIEND = 200;
  static const int POINTS_MILESTONE_5_RECIPES = 1000;

  /// Ball qo'shish (umumiy metod)
  Future<void> addPoints({
    required String userId,
    required int points,
    required String reason,
  }) async {
    try {
      final userRef = _firestore.collection('users').doc(userId);
      
      // Transaction bilan xavfsiz yangilash
      await _firestore.runTransaction((transaction) async {
        final userDoc = await transaction.get(userRef);
        
        if (!userDoc.exists) {
          throw Exception('User topilmadi');
        }
        
        final currentPoints = userDoc.data()?['points'] ?? 0;
        final newPoints = currentPoints + points;
        
        // Ball yangilash
        transaction.update(userRef, {
          'points': newPoints,
          'lastPointsUpdate': FieldValue.serverTimestamp(),
        });
        
        // Ball tarixi saqlash
        transaction.set(
          _firestore.collection('users').doc(userId).collection('pointsHistory').doc(),
          {
            'points': points,
            'reason': reason,
            'timestamp': FieldValue.serverTimestamp(),
            'totalPoints': newPoints,
          },
        );
      });
      
      print('✅ $points ball qo\'shildi: $reason');
      
      // Ball miqdori milestone'larini tekshirish
      await checkPointsMilestones(userId);
    } catch (e) {
      print('❌ Ball qo\'shishda xatolik: $e');
      rethrow;
    }
  }

  /// 1. Yangi retsept qo'shish
  Future<void> addRecipePoints(String userId) async {
    await addPoints(
      userId: userId,
      points: POINTS_NEW_RECIPE,
      reason: 'Yangi retsept qo\'shish',
    );
  }

  /// 2. Retseptga like berish
  Future<void> addLikePoints(String userId, String recipeId) async {
    // Avval like berganligini tekshirish
    final alreadyLiked = await _checkIfAlreadyLiked(userId, recipeId);
    if (!alreadyLiked) {
      await addPoints(
        userId: userId,
        points: POINTS_LIKE_RECIPE,
        reason: 'Retseptga like berish',
      );
    }
  }

  /// 3. Izoh qoldirish
  Future<void> addCommentPoints(String userId, String recipeId) async {
    await addPoints(
      userId: userId,
      points: POINTS_ADD_COMMENT,
      reason: 'Izoh qoldirish',
    );
  }

  /// 4. Rasm yuklash
  Future<void> addImageUploadPoints(String userId) async {
    await addPoints(
      userId: userId,
      points: POINTS_UPLOAD_IMAGE,
      reason: 'Rasm yuklash',
    );
  }

  /// 5. 5 yulduzli baho
  Future<void> addFiveStarRatingPoints(String userId, String recipeId) async {
    await addPoints(
      userId: userId,
      points: POINTS_FIVE_STAR_RATING,
      reason: '5 yulduzli baho berish',
    );
  }

  /// 6. Retseptni baham ko'rish
  Future<void> addSharePoints(String userId, String recipeId) async {
    await addPoints(
      userId: userId,
      points: POINTS_SHARE_RECIPE,
      reason: 'Retseptni baham ko\'rish',
    );
  }

  /// 7. Haftalik top 3 ga kirish
  Future<void> addWeeklyTop3Points(String userId, int rank) async {
    await addPoints(
      userId: userId,
      points: POINTS_WEEKLY_TOP3,
      reason: 'Haftalik top $rank o\'rinda',
    );
  }

  /// 8. Har kuni kirish (Streak)
  Future<void> addDailyStreakPoints(String userId, int streakDays) async {
    final bonusMultiplier = (streakDays / 7).floor();
    final totalPoints = POINTS_DAILY_STREAK + (bonusMultiplier * 10);
    
    await addPoints(
      userId: userId,
      points: totalPoints,
      reason: 'Ketma-ket $streakDays kun kirish',
    );
  }

  /// 9. Retseptni tahrirlash
  Future<void> addEditRecipePoints(String userId) async {
    await addPoints(
      userId: userId,
      points: POINTS_EDIT_RECIPE,
      reason: 'Retseptni tahrirlash',
    );
  }

  /// 10. Do'st taklif qilish
  Future<void> addInviteFriendPoints(String userId, String invitedUserId) async {
    await addPoints(
      userId: userId,
      points: POINTS_INVITE_FRIEND,
      reason: 'Do\'st taklif qilish',
    );
    
    // Taklif qilingan do'stga ham bonus
    await addPoints(
      userId: invitedUserId,
      points: 100,
      reason: 'Taklif orqali qo\'shilish',
    );
  }

  /// 11. 5 ta retsept milestone
  Future<void> checkAndAddMilestonePoints(String userId) async {
    final recipesCount = await _getUserRecipesCount(userId);
    
    // Har 5 ta retsept uchun bonus
    if (recipesCount > 0 && recipesCount % 5 == 0) {
      final alreadyRewarded = await _checkMilestoneRewarded(userId, recipesCount);
      if (!alreadyRewarded) {
        await addPoints(
          userId: userId,
          points: POINTS_MILESTONE_5_RECIPES,
          reason: '$recipesCount ta retsept milestone',
        );
        
        // Milestone belgilash
        await _markMilestoneRewarded(userId, recipesCount);
        
        // 🎉 Achievement notification
        await _achievementNotification.showMilestoneAchievement(
          userId: userId,
          recipesCount: recipesCount,
          points: POINTS_MILESTONE_5_RECIPES,
          language: await _getUserLanguage(userId),
        );
      }
    }
  }

  // Yordamchi metodlar
  
  /// Like berganligini tekshirish
  Future<bool> _checkIfAlreadyLiked(String userId, String recipeId) async {
    try {
      final likeDoc = await _firestore
          .collection('recipes')
          .doc(recipeId)
          .collection('likes')
          .doc(userId)
          .get();
      
      return likeDoc.exists;
    } catch (e) {
      return false;
    }
  }

  /// Foydalanuvchi retseptlari sonini olish
  Future<int> _getUserRecipesCount(String userId) async {
    try {
      final recipesSnapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('recipes')
          .get();
      
      return recipesSnapshot.docs.length;
    } catch (e) {
      return 0;
    }
  }

  /// Milestone mukofot berilganligini tekshirish
  Future<bool> _checkMilestoneRewarded(String userId, int milestone) async {
    try {
      final milestoneDoc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('milestones')
          .doc('recipes_$milestone')
          .get();
      
      return milestoneDoc.exists;
    } catch (e) {
      return false;
    }
  }

  /// Milestone mukofot berilganligini belgilash
  Future<void> _markMilestoneRewarded(String userId, int milestone) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('milestones')
          .doc('recipes_$milestone')
          .set({
        'achieved': true,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('❌ Milestone belgilashda xatolik: $e');
    }
  }

  /// Ball tarixini olish
  Stream<List<Map<String, dynamic>>> getPointsHistory(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('pointsHistory')
        .orderBy('timestamp', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'points': data['points'] ?? 0,
          'reason': data['reason'] ?? '',
          'timestamp': data['timestamp'],
          'totalPoints': data['totalPoints'] ?? 0,
        };
      }).toList();
    });
  }

  /// Daily streak tekshirish va yangilash
  Future<void> checkAndUpdateDailyStreak(String userId) async {
    try {
      final userRef = _firestore.collection('users').doc(userId);
      final userDoc = await userRef.get();
      
      if (!userDoc.exists) return;
      
      final data = userDoc.data()!;
      final lastLogin = data['lastLoginDate'] as Timestamp?;
      final currentStreak = data['loginStreak'] ?? 0;
      
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      
      if (lastLogin == null) {
        // Birinchi login
        await userRef.update({
          'lastLoginDate': Timestamp.fromDate(today),
          'loginStreak': 1,
        });
        await addDailyStreakPoints(userId, 1);
      } else {
        final lastLoginDate = lastLogin.toDate();
        final lastDay = DateTime(lastLoginDate.year, lastLoginDate.month, lastLoginDate.day);
        
        final difference = today.difference(lastDay).inDays;
        
        if (difference == 0) {
          // Bugun allaqachon kirgan
          return;
        } else if (difference == 1) {
          // Ketma-ket kun
          final newStreak = currentStreak + 1;
          await userRef.update({
            'lastLoginDate': Timestamp.fromDate(today),
            'loginStreak': newStreak,
          });
          await addDailyStreakPoints(userId, newStreak);
          
          // 🎉 Streak achievement notification
          if ([7, 30, 100, 365].contains(newStreak)) {
            await _achievementNotification.showStreakAchievement(
              userId: userId,
              streakDays: newStreak,
              language: await _getUserLanguage(userId),
            );
          }
        } else {
          // Streak uzilgan
          await userRef.update({
            'lastLoginDate': Timestamp.fromDate(today),
            'loginStreak': 1,
          });
          await addDailyStreakPoints(userId, 1);
        }
      }
    } catch (e) {
      print('❌ Daily streak tekshirishda xatolik: $e');
    }
  }
  
  /// Foydalanuvchi tilini olish
  Future<String> _getUserLanguage(String userId) async {
    try {
      final settingsDoc = await _firestore
          .collection('settings')
          .doc(userId)
          .get();
      
      if (settingsDoc.exists) {
        return settingsDoc.data()?['language'] ?? 'uz';
      }
      return 'uz';
    } catch (e) {
      return 'uz';
    }
  }
  
  /// Ball miqdori yutuqlarini tekshirish
  Future<void> checkPointsMilestones(String userId) async {
    try {
      final userDoc = await _firestore
          .collection('users')
          .doc(userId)
          .get();
      
      if (!userDoc.exists) return;
      
      final totalPoints = userDoc.data()?['points'] ?? 0;
      
      // Faqat muhim milestone'larda notification
      if ([1000, 5000, 10000, 25000, 50000].contains(totalPoints)) {
        final alreadyNotified = await _checkPointsMilestoneNotified(userId, totalPoints);
        if (!alreadyNotified) {
          await _achievementNotification.showPointsMilestone(
            userId: userId,
            totalPoints: totalPoints,
            language: await _getUserLanguage(userId),
          );
          await _markPointsMilestoneNotified(userId, totalPoints);
        }
      }
    } catch (e) {
      print('❌ Points milestone tekshirishda xatolik: $e');
    }
  }
  
  /// Points milestone notified tekshirish
  Future<bool> _checkPointsMilestoneNotified(String userId, int points) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('achievements')
          .doc('points_$points')
          .get();
      return doc.exists;
    } catch (e) {
      return false;
    }
  }
  
  /// Points milestone notified belgilash
  Future<void> _markPointsMilestoneNotified(String userId, int points) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('achievements')
          .doc('points_$points')
          .set({'notified': true});
    } catch (e) {
      print('❌ Points milestone belgilashda xatolik: $e');
    }
  }
}
