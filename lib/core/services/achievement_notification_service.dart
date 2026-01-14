import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Achievement Notification Service
/// Yutuqlar ochilganda push notification yuboradi
class AchievementNotificationService {
  static final AchievementNotificationService _instance = 
      AchievementNotificationService._internal();
  factory AchievementNotificationService() => _instance;
  AchievementNotificationService._internal();

  final FlutterLocalNotificationsPlugin _localNotifications = 
      FlutterLocalNotificationsPlugin();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  bool _initialized = false;

  /// Notification tizimini ishga tushirish
  Future<void> initialize() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    _initialized = true;
    print('✅ Achievement Notification Service initialized');
  }

  /// Notification bosilganda
  void _onNotificationTapped(NotificationResponse response) {
    print('👆 Achievement notification tapped: ${response.payload}');
    // TODO: Achievement ekraniga o'tish
  }

  /// Yutuq ochilganda notification ko'rsatish
  Future<void> showAchievementUnlocked({
    required String achievementId,
    required String title,
    required String description,
    required String emoji,
    required int points,
    String language = 'uz',
  }) async {
    try {
      // Notification matnini tayyorlash
      final notificationTitle = _getNotificationTitle(language);
      final notificationBody = _getNotificationBody(
        title: title,
        points: points,
        emoji: emoji,
        language: language,
      );

      // Android notification sozlamalari
      final androidDetails = AndroidNotificationDetails(
        'achievement_channel',
        'Yutuqlar',
        channelDescription: 'Yangi yutuqlar ochilganda xabar beradi',
        importance: Importance.high,
        priority: Priority.high,
        showWhen: true,
        styleInformation: BigTextStyleInformation(
          notificationBody,
          contentTitle: notificationTitle,
          summaryText: _getSummaryText(points, language),
        ),
        icon: '@mipmap/ic_launcher',
        largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      );

      // iOS notification sozlamalari
      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        sound: 'default',
        threadIdentifier: 'achievement',
      );

      final details = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      // Notification ko'rsatish
      await _localNotifications.show(
        achievementId.hashCode,
        notificationTitle,
        notificationBody,
        details,
        payload: 'achievement:$achievementId',
      );

      print('✅ Achievement notification ko\'rsatildi: $title');
    } catch (e) {
      print('❌ Achievement notification xatosi: $e');
    }
  }

  /// Milestone notification (5, 10, 15 retsept)
  Future<void> showMilestoneAchievement({
    required String userId,
    required int recipesCount,
    required int points,
    String language = 'uz',
  }) async {
    final emoji = _getMilestoneEmoji(recipesCount);
    final title = _getMilestoneTitle(recipesCount, language);
    final description = _getMilestoneDescription(recipesCount, language);

    await showAchievementUnlocked(
      achievementId: 'milestone_$recipesCount',
      title: title,
      description: description,
      emoji: emoji,
      points: points,
      language: language,
    );

    // Database'ga saqlash
    await _saveAchievementToDatabase(
      userId: userId,
      achievementId: 'milestone_$recipesCount',
      title: title,
      description: description,
      points: points,
    );
  }

  /// Ball miqdori yutuqlari (1000, 5000, 10000 ball)
  Future<void> showPointsMilestone({
    required String userId,
    required int totalPoints,
    String language = 'uz',
  }) async {
    // Faqat 1000, 5000, 10000, 25000, 50000 ball yutuqlarini ko'rsatish
    if (![1000, 5000, 10000, 25000, 50000].contains(totalPoints)) return;

    final emoji = _getPointsEmoji(totalPoints);
    final title = _getPointsTitle(totalPoints, language);
    final description = _getPointsDescription(totalPoints, language);

    await showAchievementUnlocked(
      achievementId: 'points_$totalPoints',
      title: title,
      description: description,
      emoji: emoji,
      points: totalPoints ~/ 10, // Bonus ball: umumiy balning 10%
      language: language,
    );

    await _saveAchievementToDatabase(
      userId: userId,
      achievementId: 'points_$totalPoints',
      title: title,
      description: description,
      points: totalPoints ~/ 10,
    );
  }

  /// Streak yutuqlari (7, 30, 100 kun)
  Future<void> showStreakAchievement({
    required String userId,
    required int streakDays,
    String language = 'uz',
  }) async {
    // Faqat muhim streak'larni ko'rsatish
    if (![7, 30, 100, 365].contains(streakDays)) return;

    final emoji = _getStreakEmoji(streakDays);
    final title = _getStreakTitle(streakDays, language);
    final description = _getStreakDescription(streakDays, language);
    final points = _getStreakPoints(streakDays);

    await showAchievementUnlocked(
      achievementId: 'streak_$streakDays',
      title: title,
      description: description,
      emoji: emoji,
      points: points,
      language: language,
    );

    await _saveAchievementToDatabase(
      userId: userId,
      achievementId: 'streak_$streakDays',
      title: title,
      description: description,
      points: points,
    );
  }

  /// Leaderboard yutuqlari (Top 1, 3, 10)
  Future<void> showLeaderboardAchievement({
    required String userId,
    required int rank,
    String language = 'uz',
  }) async {
    if (![1, 3, 10].contains(rank)) return;

    final emoji = _getLeaderboardEmoji(rank);
    final title = _getLeaderboardTitle(rank, language);
    final description = _getLeaderboardDescription(rank, language);
    final points = _getLeaderboardPoints(rank);

    await showAchievementUnlocked(
      achievementId: 'leaderboard_top_$rank',
      title: title,
      description: description,
      emoji: emoji,
      points: points,
      language: language,
    );

    await _saveAchievementToDatabase(
      userId: userId,
      achievementId: 'leaderboard_top_$rank',
      title: title,
      description: description,
      points: points,
    );
  }

  // ==================== YORDAMCHI METODLAR ====================

  /// Achievement'ni database'ga saqlash
  Future<void> _saveAchievementToDatabase({
    required String userId,
    required String achievementId,
    required String title,
    required String description,
    required int points,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('achievements')
          .doc(achievementId)
          .set({
        'title': title,
        'description': description,
        'points': points,
        'unlockedAt': FieldValue.serverTimestamp(),
        'seen': false,
      });
    } catch (e) {
      print('❌ Achievement saqlashda xato: $e');
    }
  }

  /// Notification title
  String _getNotificationTitle(String language) {
    switch (language) {
      case 'uz':
        return '🎉 Yangi yutuq ochildi!';
      case 'ru':
        return '🎉 Новое достижение!';
      case 'en':
        return '🎉 Achievement Unlocked!';
      default:
        return '🎉 Yangi yutuq ochildi!';
    }
  }

  /// Notification body
  String _getNotificationBody({
    required String title,
    required int points,
    required String emoji,
    required String language,
  }) {
    switch (language) {
      case 'uz':
        return '$emoji $title - +$points ball';
      case 'ru':
        return '$emoji $title - +$points очков';
      case 'en':
        return '$emoji $title - +$points points';
      default:
        return '$emoji $title - +$points ball';
    }
  }

  /// Summary text
  String _getSummaryText(int points, String language) {
    switch (language) {
      case 'uz':
        return '+$points ball olasiz';
      case 'ru':
        return '+$points очков получено';
      case 'en':
        return '+$points points earned';
      default:
        return '+$points ball olasiz';
    }
  }

  // ==================== MILESTONE METODLARI ====================

  String _getMilestoneEmoji(int count) {
    if (count >= 50) return '🏆';
    if (count >= 25) return '💎';
    if (count >= 15) return '⭐';
    if (count >= 10) return '🌟';
    return '✨';
  }

  String _getMilestoneTitle(int count, String language) {
    switch (language) {
      case 'uz':
        return '$count ta retsept qo\'shildi!';
      case 'ru':
        return 'Добавлено $count рецептов!';
      case 'en':
        return '$count Recipes Added!';
      default:
        return '$count ta retsept qo\'shildi!';
    }
  }

  String _getMilestoneDescription(int count, String language) {
    switch (language) {
      case 'uz':
        return 'Siz $count ta mazali retsept qo\'shdingiz. Ajoyib!';
      case 'ru':
        return 'Вы добавили $count вкусных рецептов. Отлично!';
      case 'en':
        return 'You\'ve added $count delicious recipes. Amazing!';
      default:
        return 'Siz $count ta mazali retsept qo\'shdingiz. Ajoyib!';
    }
  }

  // ==================== POINTS METODLARI ====================

  String _getPointsEmoji(int points) {
    if (points >= 50000) return '💰';
    if (points >= 25000) return '💸';
    if (points >= 10000) return '💵';
    if (points >= 5000) return '💴';
    return '💳';
  }

  String _getPointsTitle(int points, String language) {
    switch (language) {
      case 'uz':
        return '$points ball to\'plandi!';
      case 'ru':
        return 'Набрано $points очков!';
      case 'en':
        return '$points Points Earned!';
      default:
        return '$points ball to\'plandi!';
    }
  }

  String _getPointsDescription(int points, String language) {
    switch (language) {
      case 'uz':
        return 'Siz jami $points ball to\'pladingiz. Rahmat!';
      case 'ru':
        return 'Вы набрали в общей сложности $points очков. Спасибо!';
      case 'en':
        return 'You\'ve earned a total of $points points. Thank you!';
      default:
        return 'Siz jami $points ball to\'pladingiz. Rahmat!';
    }
  }

  // ==================== STREAK METODLARI ====================

  String _getStreakEmoji(int days) {
    if (days >= 365) return '🔥';
    if (days >= 100) return '🌟';
    if (days >= 30) return '⚡';
    return '✨';
  }

  String _getStreakTitle(int days, String language) {
    switch (language) {
      case 'uz':
        return '$days kunlik streak!';
      case 'ru':
        return 'Стрик на $days дней!';
      case 'en':
        return '$days Day Streak!';
      default:
        return '$days kunlik streak!';
    }
  }

  String _getStreakDescription(int days, String language) {
    switch (language) {
      case 'uz':
        return 'Siz $days kun ketma-ket kirdingiz. Zo\'r!';
      case 'ru':
        return 'Вы заходили $days дней подряд. Отлично!';
      case 'en':
        return 'You\'ve logged in for $days consecutive days. Great!';
      default:
        return 'Siz $days kun ketma-ket kirdingiz. Zo\'r!';
    }
  }

  int _getStreakPoints(int days) {
    if (days >= 365) return 5000;
    if (days >= 100) return 2000;
    if (days >= 30) return 500;
    if (days >= 7) return 100;
    return 50;
  }

  // ==================== LEADERBOARD METODLARI ====================

  String _getLeaderboardEmoji(int rank) {
    if (rank == 1) return '🥇';
    if (rank <= 3) return '🥈';
    if (rank <= 10) return '🥉';
    return '🏅';
  }

  String _getLeaderboardTitle(int rank, String language) {
    switch (language) {
      case 'uz':
        return 'Top $rank o\'rinda!';
      case 'ru':
        return 'Топ $rank!';
      case 'en':
        return 'Top $rank!';
      default:
        return 'Top $rank o\'rinda!';
    }
  }

  String _getLeaderboardDescription(int rank, String language) {
    switch (language) {
      case 'uz':
        return 'Siz leaderboard\'da $rank-o\'ringa chiqdingiz!';
      case 'ru':
        return 'Вы заняли $rank-е место в рейтинге!';
      case 'en':
        return 'You\'ve reached #$rank on the leaderboard!';
      default:
        return 'Siz leaderboard\'da $rank-o\'ringa chiqdingiz!';
    }
  }

  int _getLeaderboardPoints(int rank) {
    if (rank == 1) return 1000;
    if (rank <= 3) return 500;
    if (rank <= 10) return 250;
    return 100;
  }
}
