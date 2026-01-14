import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apk/features/daily_challenges/models/daily_challenge.dart';
import 'package:apk/core/services/points_service.dart';
import 'package:apk/core/services/achievement_notification_service.dart';

/// Daily Challenge Service
/// Kunlik vazifalarni boshqaradi
class DailyChallengeService {
  static final DailyChallengeService _instance = DailyChallengeService._internal();
  factory DailyChallengeService() => _instance;
  DailyChallengeService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final PointsService _pointsService = PointsService();
  final AchievementNotificationService _achievementNotification =
      AchievementNotificationService();

  /// Get today's active challenges
  Stream<List<DailyChallenge>> getTodaysChallenges() {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return _firestore
        .collection('dailyChallenges')
        .where('isActive', isEqualTo: true)
        .where('startDate', isLessThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('endDate', isGreaterThan: Timestamp.fromDate(endOfDay))
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => DailyChallenge.fromFirestore(doc)).toList());
  }

  /// Get user's challenge progress
  Stream<List<UserChallengeProgress>> getUserChallengeProgress(String userId) {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);

    return _firestore
        .collection('users')
        .doc(userId)
        .collection('challengeProgress')
        .where('lastUpdated', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UserChallengeProgress.fromFirestore(doc))
            .toList());
  }

  /// Update challenge progress
  Future<void> updateChallengeProgress({
    required String userId,
    required String challengeId,
    required String challengeType,
    int increment = 1,
  }) async {
    try {
      final progressRef = _firestore
          .collection('users')
          .doc(userId)
          .collection('challengeProgress')
          .doc(challengeId);

      await _firestore.runTransaction((transaction) async {
        final progressDoc = await transaction.get(progressRef);
        final challengeDoc = await transaction.get(
          _firestore.collection('dailyChallenges').doc(challengeId),
        );

        if (!challengeDoc.exists) {
          throw Exception('Challenge not found');
        }

        final challenge = DailyChallenge.fromFirestore(challengeDoc);

        if (progressDoc.exists) {
          // Update existing progress
          final progress = UserChallengeProgress.fromFirestore(progressDoc);
          
          if (progress.isCompleted) {
            // Already completed, do nothing
            return;
          }

          final newValue = progress.currentValue + increment;
          final isCompleted = newValue >= challenge.targetValue;

          transaction.update(progressRef, {
            'currentValue': newValue,
            'isCompleted': isCompleted,
            'completedAt': isCompleted ? FieldValue.serverTimestamp() : null,
            'lastUpdated': FieldValue.serverTimestamp(),
          });

          if (isCompleted) {
            // Send notification
            await _sendChallengeCompletedNotification(
              userId: userId,
              challenge: challenge,
            );
          }
        } else {
          // Create new progress
          final isCompleted = increment >= challenge.targetValue;

          transaction.set(progressRef, {
            'challengeId': challengeId,
            'userId': userId,
            'currentValue': increment,
            'targetValue': challenge.targetValue,
            'isCompleted': isCompleted,
            'completedAt': isCompleted ? FieldValue.serverTimestamp() : null,
            'rewardClaimed': false,
            'lastUpdated': FieldValue.serverTimestamp(),
          });

          if (isCompleted) {
            // Send notification
            await _sendChallengeCompletedNotification(
              userId: userId,
              challenge: challenge,
            );
          }
        }
      });

      print('✅ Challenge progress updated: $challengeType');
    } catch (e) {
      print('❌ Challenge progress update error: $e');
    }
  }

  /// Claim challenge reward
  Future<void> claimChallengeReward({
    required String userId,
    required String challengeId,
    required String language,
  }) async {
    try {
      final progressRef = _firestore
          .collection('users')
          .doc(userId)
          .collection('challengeProgress')
          .doc(challengeId);

      final progressDoc = await progressRef.get();

      if (!progressDoc.exists) {
        throw Exception('Progress not found');
      }

      final progress = UserChallengeProgress.fromFirestore(progressDoc);

      if (!progress.canClaimReward) {
        throw Exception('Reward already claimed or challenge not completed');
      }

      // Get challenge details
      final challengeDoc = await _firestore
          .collection('dailyChallenges')
          .doc(challengeId)
          .get();

      if (!challengeDoc.exists) {
        throw Exception('Challenge not found');
      }

      final challenge = DailyChallenge.fromFirestore(challengeDoc);

      // Give reward
      await _pointsService.addPoints(
        userId: userId,
        points: challenge.rewardPoints,
        reason: 'Daily Challenge: ${challenge.getTitle(language)}',
      );

      // Mark as claimed
      await progressRef.update({
        'rewardClaimed': true,
        'rewardClaimedAt': FieldValue.serverTimestamp(),
      });

      print('✅ Challenge reward claimed: +${challenge.rewardPoints} points');
    } catch (e) {
      print('❌ Challenge reward claim error: $e');
      rethrow;
    }
  }

  /// Send challenge completed notification
  Future<void> _sendChallengeCompletedNotification({
    required String userId,
    required DailyChallenge challenge,
  }) async {
    try {
      final language = await _getUserLanguage(userId);

      await _achievementNotification.showAchievementUnlocked(
        achievementId: 'daily_challenge_${challenge.id}',
        title: challenge.getTitle(language),
        description: challenge.getDescription(language),
        emoji: challenge.emoji,
        points: challenge.rewardPoints,
        language: language,
      );
    } catch (e) {
      print('❌ Challenge notification error: $e');
    }
  }

  /// Get user language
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

  /// Create predefined challenges (for admin)
  Future<void> createPredefinedChallenges() async {
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      final challenges = [
        // Challenge 1: Add recipes
        DailyChallenge(
          id: 'add_3_recipes',
          titleUz: '3 ta retsept qo\'shing',
          titleRu: 'Добавьте 3 рецепта',
          titleEn: 'Add 3 Recipes',
          descriptionUz: 'Bugun 3 ta yangi retsept qo\'shing',
          descriptionRu: 'Добавьте 3 новых рецепта сегодня',
          descriptionEn: 'Add 3 new recipes today',
          type: 'add_recipe',
          targetValue: 3,
          rewardPoints: 300,
          emoji: '📝',
          startDate: startOfDay,
          endDate: endOfDay,
          isActive: true,
        ),
        // Challenge 2: Upload images
        DailyChallenge(
          id: 'add_5_images',
          titleUz: '5 ta rasm yuklang',
          titleRu: 'Загрузите 5 фото',
          titleEn: 'Upload 5 Photos',
          descriptionUz: 'Retseptlaringizga 5 ta rasm qo\'shing',
          descriptionRu: 'Добавьте 5 фото к рецептам',
          descriptionEn: 'Add 5 photos to recipes',
          type: 'add_image',
          targetValue: 5,
          rewardPoints: 200,
          emoji: '📸',
          startDate: startOfDay,
          endDate: endOfDay,
          isActive: true,
        ),
        // Challenge 3: Get ratings
        DailyChallenge(
          id: 'get_10_likes',
          titleUz: '10 ta like oling',
          titleRu: 'Получите 10 лайков',
          titleEn: 'Get 10 Likes',
          descriptionUz: 'Retseptlaringizga 10 ta like yig\'ing',
          descriptionRu: 'Наберите 10 лайков на рецепты',
          descriptionEn: 'Collect 10 likes on recipes',
          type: 'get_rating',
          targetValue: 10,
          rewardPoints: 500,
          emoji: '❤️',
          startDate: startOfDay,
          endDate: endOfDay,
          isActive: true,
        ),
        // Challenge 4: Login streak
        DailyChallenge(
          id: 'login_streak_7',
          titleUz: '7 kun ketma-ket kiring',
          titleRu: 'Заходите 7 дней подряд',
          titleEn: '7 Day Login Streak',
          descriptionUz: '7 kun davomida har kuni kiring',
          descriptionRu: 'Заходите каждый день в течение 7 дней',
          descriptionEn: 'Log in every day for 7 days',
          type: 'streak',
          targetValue: 7,
          rewardPoints: 1000,
          emoji: '🔥',
          startDate: startOfDay,
          endDate: startOfDay.add(const Duration(days: 7)),
          isActive: true,
        ),
        // Challenge 5: Share recipes
        DailyChallenge(
          id: 'share_3_recipes',
          titleUz: '3 ta retsept ulashing',
          titleRu: 'Поделитесь 3 рецептами',
          titleEn: 'Share 3 Recipes',
          descriptionUz: '3 ta retseptingizni do\'stlaringiz bilan ulashing',
          descriptionRu: 'Поделитесь 3 рецептами с друзьями',
          descriptionEn: 'Share 3 recipes with friends',
          type: 'share',
          targetValue: 3,
          rewardPoints: 400,
          emoji: '🔗',
          startDate: startOfDay,
          endDate: endOfDay,
          isActive: true,
        ),
      ];

      // Save challenges to Firestore
      for (final challenge in challenges) {
        await _firestore
            .collection('dailyChallenges')
            .doc(challenge.id)
            .set(challenge.toFirestore());
      }

      print('✅ Predefined challenges created');
    } catch (e) {
      print('❌ Predefined challenges creation error: $e');
    }
  }

  /// Check and update recipe-related challenges
  Future<void> checkRecipeChallenges(String userId) async {
    try {
      final challenges = await getTodaysChallenges().first;

      for (final challenge in challenges) {
        if (challenge.type == 'add_recipe') {
          await updateChallengeProgress(
            userId: userId,
            challengeId: challenge.id,
            challengeType: 'add_recipe',
            increment: 1,
          );
        }
      }
    } catch (e) {
      print('❌ Recipe challenge check error: $e');
    }
  }

  /// Check and update image-related challenges
  Future<void> checkImageChallenges(String userId) async {
    try {
      final challenges = await getTodaysChallenges().first;

      for (final challenge in challenges) {
        if (challenge.type == 'add_image') {
          await updateChallengeProgress(
            userId: userId,
            challengeId: challenge.id,
            challengeType: 'add_image',
            increment: 1,
          );
        }
      }
    } catch (e) {
      print('❌ Image challenge check error: $e');
    }
  }

  /// Check and update rating-related challenges
  Future<void> checkRatingChallenges(String userId) async {
    try {
      final challenges = await getTodaysChallenges().first;

      for (final challenge in challenges) {
        if (challenge.type == 'get_rating') {
          await updateChallengeProgress(
            userId: userId,
            challengeId: challenge.id,
            challengeType: 'get_rating',
            increment: 1,
          );
        }
      }
    } catch (e) {
      print('❌ Rating challenge check error: $e');
    }
  }

  /// Check and update share-related challenges
  Future<void> checkShareChallenges(String userId) async {
    try {
      final challenges = await getTodaysChallenges().first;

      for (final challenge in challenges) {
        if (challenge.type == 'share') {
          await updateChallengeProgress(
            userId: userId,
            challengeId: challenge.id,
            challengeType: 'share',
            increment: 1,
          );
        }
      }
    } catch (e) {
      print('❌ Share challenge check error: $e');
    }
  }
}
