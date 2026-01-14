import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apk/features/leaderboard/models/user_rating.dart';
import 'package:apk/features/leaderboard/models/weekly_history.dart';
import 'package:apk/utils/constants.dart';
import 'package:apk/core/services/public_profile_service.dart';
import 'package:apk/core/services/notification_service.dart';

/// Reyting tizimi servisi
class RatingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final PublicProfileService _publicProfileService = PublicProfileService();
  final NotificationService _notificationService = NotificationService();

  /// Yangi retsept qo'shilganda ball qo'shish
  Future<void> addRecipePoints(String userId, String username, String avatarUrl) async {
    try {
      final ratingRef = _firestore
          .collection(AppConstants.ratingsCollection)
          .doc(userId);

      // Hozirgi reytingni olish
      final ratingDoc = await ratingRef.get();
      int oldRank = 0;

      if (ratingDoc.exists) {
        // Mavjud reyting - yangilash
        final currentRating = UserRating.fromFirestore(ratingDoc.data()!, userId);
        oldRank = currentRating.rank;
        final updatedRating = currentRating.addRecipePoints(AppConstants.pointsPerRecipe);
        await ratingRef.set(updatedRating.toFirestore());
      } else {
        // Yangi reyting yaratish
        final newRating = UserRating(
          userId: userId,
          username: username,
          avatarUrl: avatarUrl,
          totalPoints: AppConstants.pointsPerRecipe,
          weeklyPoints: AppConstants.pointsPerRecipe,
          recipeCount: 1,
          weeklyRecipeCount: 1,
          rank: 0,
          lastUpdated: DateTime.now(),
        );
        await ratingRef.set(newRating.toFirestore());
      }

      // Public profile'ni yangilash
      await _publicProfileService.updatePublicProfile(
        userId: userId,
        username: username,
        avatarUrl: avatarUrl,
      );

      // Rankingni yangilash va notification yuborish
      await updateRankings(userId: userId, oldRank: oldRank);
    } catch (e) {
      throw Exception('Ball qo\'shishda xato: $e');
    }
  }

  /// Retsept o'chirilganda ballni kamaytirish
  Future<void> removeRecipePoints(String userId) async {
    try {
      final ratingRef = _firestore
          .collection(AppConstants.ratingsCollection)
          .doc(userId);

      final ratingDoc = await ratingRef.get();
      if (ratingDoc.exists) {
        final currentRating = UserRating.fromFirestore(ratingDoc.data()!, userId);
        final oldRank = currentRating.rank;

        // Ballni kamaytirish (0 dan past bo'lmasin)
        final newTotalPoints = (currentRating.totalPoints - AppConstants.pointsPerRecipe).clamp(0, double.infinity).toInt();
        final newWeeklyPoints = (currentRating.weeklyPoints - AppConstants.pointsPerRecipe).clamp(0, double.infinity).toInt();
        final newRecipeCount = (currentRating.recipeCount - 1).clamp(0, double.infinity).toInt();
        final newWeeklyRecipeCount = (currentRating.weeklyRecipeCount - 1).clamp(0, double.infinity).toInt();

        final updatedRating = UserRating(
          userId: userId,
          username: currentRating.username,
          avatarUrl: currentRating.avatarUrl,
          totalPoints: newTotalPoints,
          weeklyPoints: newWeeklyPoints,
          recipeCount: newRecipeCount,
          weeklyRecipeCount: newWeeklyRecipeCount,
          rank: currentRating.rank,
          lastUpdated: DateTime.now(),
        );

        await ratingRef.set(updatedRating.toFirestore());
        await updateRankings(userId: userId, oldRank: oldRank);
      }
    } catch (e) {
      throw Exception('Ball kamaytirishda xato: $e');
    }
  }

  /// Reyting jadvalini yangilash (rank berish)
  /// [userId] va [oldRank] parametrlari notification yuborish uchun
  Future<void> updateRankings({String? userId, int? oldRank}) async {
    try {
      print('📊 Updating rankings...');
      
      // Barcha foydalanuvchilarni weeklyPoints bo'yicha sort qilish
      final ratingsSnapshot = await _firestore
          .collection(AppConstants.ratingsCollection)
          .orderBy('weeklyPoints', descending: true)
          .get();

      // Rank o'zgarishlarini saqlash
      final Map<String, Map<String, int>> rankChanges = {};

      // Avval barcha yangi ranklarni hisoblash
      int rank = 1;
      for (var doc in ratingsSnapshot.docs) {
        final oldRating = UserRating.fromFirestore(doc.data(), doc.id);
        final newRank = rank;
        
        // Agar rank o'zgargan bo'lsa, saqlab qo'yamiz
        if (oldRating.rank != 0 && oldRating.rank != newRank) {
          rankChanges[doc.id] = {
            'oldRank': oldRating.rank,
            'newRank': newRank,
          };
        }
        
        rank++;
      }

      // Hozir faqat rank fieldini batch update qilamiz
      final batch = _firestore.batch();
      rank = 1;
      
      for (var doc in ratingsSnapshot.docs) {
        final ref = _firestore
            .collection(AppConstants.ratingsCollection)
            .doc(doc.id);
        
        batch.update(ref, {'rank': rank});
        rank++;
      }

      await batch.commit();
      print('✅ Rankings yangilandi');

      // Faqat berilgan userId uchun notification yuborish
      if (userId != null && oldRank != null && rankChanges.containsKey(userId)) {
        final changes = rankChanges[userId]!;
        final newRank = changes['newRank']!;
        
        // Agar rank haqiqatdan ham o'zgargan bo'lsa
        if (oldRank != newRank && oldRank != 0) {
          print('📱 Sending notification: $userId ($oldRank → $newRank)');
          
          // User tilini olish
          try {
            final userDoc = await _firestore
                .collection(AppConstants.usersCollection)
                .doc(userId)
                .get();
            
            if (userDoc.exists) {
              final language = userDoc.data()?['language'] ?? 'uz';
              await _notificationService.sendRankChangeNotification(
                userId: userId,
                oldRank: oldRank,
                newRank: newRank,
                language: language,
              );
              print('✅ Notification yuborildi: $userId');
            }
          } catch (e) {
            print('⚠️ Notification yuborishda xato: $e');
          }
        }
      }
    } catch (e) {
      print('❌ Reyting yangilashda xato: $e');
      throw Exception('Reyting yangilashda xato: $e');
    }
  }

  /// Top 10 foydalanuvchilarni olish
  Stream<List<UserRating>> getTopRatings({int limit = 10}) {
    return _firestore
        .collection(AppConstants.ratingsCollection)
        .orderBy('weeklyPoints', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UserRating.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  /// Foydalanuvchi reytingini olish
  Stream<UserRating?> getUserRating(String userId) {
    return _firestore
        .collection(AppConstants.ratingsCollection)
        .doc(userId)
        .snapshots()
        .map((doc) {
      if (doc.exists) {
        return UserRating.fromFirestore(doc.data()!, doc.id);
      }
      return null;
    });
  }

  /// Haftalik balllarni reset qilish (har dushanba)
  Future<void> resetWeeklyPoints() async {
    try {
      final ratingsSnapshot = await _firestore
          .collection(AppConstants.ratingsCollection)
          .get();

      final batch = _firestore.batch();
      final weekDates = WeeklyHistory.getCurrentWeekDates();
      final weekId = WeeklyHistory.generateWeekId(weekDates['start']!);

      for (var doc in ratingsSnapshot.docs) {
        final rating = UserRating.fromFirestore(doc.data(), doc.id);

        // Haftalik tarixga saqlash
        final historyRef = _firestore
            .collection(AppConstants.weeklyHistoryCollection)
            .doc(weekId)
            .collection('users')
            .doc(rating.userId);

        final history = WeeklyHistory(
          weekId: weekId,
          userId: rating.userId,
          pointsEarned: rating.weeklyPoints,
          recipesAdded: rating.weeklyRecipeCount,
          finalRank: rating.rank,
          weekStart: weekDates['start']!,
          weekEnd: weekDates['end']!,
        );

        batch.set(historyRef, history.toFirestore());

        // Haftalik balllarni reset qilish
        final updatedRating = rating.resetWeeklyPoints();
        batch.update(doc.reference, updatedRating.toFirestore());
      }

      await batch.commit();
      
      // Reset qilingandan keyin ranking'ni yangilash (notification'siz)
      await updateRankings();
    } catch (e) {
      throw Exception('Haftalik reset da xato: $e');
    }
  }

  /// Haftalik tarixni olish
  Future<List<WeeklyHistory>> getWeeklyHistory(String userId, {int limit = 10}) async {
    try {
      final historySnapshot = await _firestore
          .collectionGroup('users')
          .where('userId', isEqualTo: userId)
          .orderBy('weekStart', descending: true)
          .limit(limit)
          .get();

      return historySnapshot.docs
          .map((doc) => WeeklyHistory.fromFirestore(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Tarixni olishda xato: $e');
    }
  }

  /// Barcha vaqt uchun top foydalanuvchilarni olish (totalPoints bo'yicha)
  Stream<List<UserRating>> getAllTimeTopRatings({int limit = 10}) {
    return _firestore
        .collection(AppConstants.ratingsCollection)
        .orderBy('totalPoints', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UserRating.fromFirestore(doc.data(), doc.id))
            .toList());
  }
}
