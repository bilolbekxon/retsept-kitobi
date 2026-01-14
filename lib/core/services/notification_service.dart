import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:apk/utils/constants.dart';

/// Push Notification Service
/// Leaderboard o'zgarishlarini kuzatadi va foydalanuvchiga xabar yuboradi
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  /// Notification'ni ishga tushirish
  Future<void> initialize(String userId) async {
    if (_initialized) return;

    try {
      // Permission so'rash
      final settings = await _messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        print('✅ Notification permission granted');

        // FCM Token olish
        final token = await _messaging.getToken();
        if (token != null) {
          print('📱 FCM Token: $token');
          await _saveTokenToDatabase(userId, token);
        }

        // Token refresh qilinganda yangilash
        _messaging.onTokenRefresh.listen((newToken) {
          print('🔄 FCM Token yangilandi: $newToken');
          _saveTokenToDatabase(userId, newToken);
        });

        // Local notifications sozlash
        await _initializeLocalNotifications();

        // Foreground notifications
        FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

        // Background notifications
        FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);

        _initialized = true;
        print('✅ Notification Service initialized');
      } else {
        print('⚠️ Notification permission denied');
      }
    } catch (e) {
      print('❌ Notification initialization error: $e');
    }
  }

  /// Local notifications'ni sozlash
  Future<void> _initializeLocalNotifications() async {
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

    // Android notification channel yaratish
    const androidChannel = AndroidNotificationChannel(
      'leaderboard_channel',
      'Leaderboard Notifications',
      description: 'Leaderboard o\'zgarishlari haqida xabarlar',
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(androidChannel);
  }

  /// FCM Token'ni database'ga saqlash
  Future<void> _saveTokenToDatabase(String userId, String token) async {
    try {
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .update({
        'fcmToken': token,
        'fcmTokenUpdatedAt': FieldValue.serverTimestamp(),
      });
      print('✅ FCM Token saqlandi');
    } catch (e) {
      print('❌ FCM Token saqlashda xato: $e');
    }
  }

  /// Foreground message (app ochiq)
  void _handleForegroundMessage(RemoteMessage message) {
    print('📩 Foreground message: ${message.notification?.title}');
    
    if (message.notification != null) {
      _showLocalNotification(
        title: message.notification!.title ?? 'Yangi xabar',
        body: message.notification!.body ?? '',
        payload: message.data.toString(),
      );
    }
  }

  /// Background message (app yopiq)
  void _handleBackgroundMessage(RemoteMessage message) {
    print('📩 Background message opened: ${message.notification?.title}');
    // Notification bosilganda nima qilish kerakligini bu yerda yozasiz
  }

  /// Notification bosilganda
  void _onNotificationTapped(NotificationResponse response) {
    print('👆 Notification tapped: ${response.payload}');
    // Leaderboard ekraniga o'tish yoki boshqa action
  }

  /// Local notification ko'rsatish
  Future<void> _showLocalNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'leaderboard_channel',
      'Leaderboard Notifications',
      channelDescription: 'Leaderboard o\'zgarishlari haqida xabarlar',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      playSound: true,
      enableVibration: true,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title,
      body,
      details,
      payload: payload,
    );
  }

  /// Leaderboard o'zgarishi haqida notification yuborish
  /// MUHIM: Faqat rank o'zgargan foydalanuvchiga yuboriladi
  Future<void> sendRankChangeNotification({
    required String userId,
    required int oldRank,
    required int newRank,
    required String language,
  }) async {
    try {
      print('📲 Preparing notification for user: $userId');
      print('   Old rank: $oldRank → New rank: $newRank');
      
      // Agar rank o'zgarmagan bo'lsa, notification yubormaymiz
      if (oldRank == newRank) {
        print('⚠️ Rank o\'zgarmagan, notification kerak emas');
        return;
      }

      // Agar oldRank 0 bo'lsa (yangi foydalanuvchi), notification yubormaymiz
      if (oldRank == 0) {
        print('⚠️ Yangi foydalanuvchi, notification kerak emas');
        return;
      }

      // Foydalanuvchi sozlamalarini tekshirish
      final userDoc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();

      if (!userDoc.exists) {
        print('⚠️ Foydalanuvchi topilmadi');
        return;
      }

      final userData = userDoc.data()!;
      final notificationsEnabled = userData['notifications'] ?? true;

      if (!notificationsEnabled) {
        print('⚠️ Notifications o\'chirilgan');
        return;
      }

      // Xabar matnini tayyorlash
      String title, body;
      String emoji;
      
      if (newRank < oldRank) {
        // Ko'tarildi! 🎉
        emoji = _getRankEmoji(newRank);
        title = _getTitle(language, isRankUp: true);
        body = _getBody(language, oldRank: oldRank, newRank: newRank, isRankUp: true);
      } else if (newRank > oldRank) {
        // Tushdi 😔
        emoji = '📉';
        title = _getTitle(language, isRankUp: false);
        body = _getBody(language, oldRank: oldRank, newRank: newRank, isRankUp: false);
      } else {
        // O'zgarmagan (bu yerga kelmaydi)
        print('⚠️ Rank o\'zgarmagan');
        return;
      }

      // Local notification ko'rsatish
      await _showLocalNotification(
        title: '$emoji $title',
        body: body,
        payload: 'leaderboard',
      );

      // Firestore'ga notification saqlash (ixtiyoriy - tarix uchun)
      try {
        await _firestore
            .collection(AppConstants.usersCollection)
            .doc(userId)
            .collection('notifications')
            .add({
          'type': 'rank_change',
          'title': title,
          'body': body,
          'oldRank': oldRank,
          'newRank': newRank,
          'isRankUp': newRank < oldRank,
          'timestamp': FieldValue.serverTimestamp(),
          'read': false,
        });
      } catch (e) {
        print('⚠️ Notification tarixga saqlanmadi: $e');
      }

      print('✅ Notification yuborildi: $userId ($oldRank → $newRank)');
    } catch (e) {
      print('❌ Notification yuborishda xato: $e');
    }
  }

  /// Rank bo'yicha emoji
  String _getRankEmoji(int rank) {
    switch (rank) {
      case 1:
        return '🥇';
      case 2:
        return '🥈';
      case 3:
        return '🥉';
      default:
        return '📊';
    }
  }

  /// Til bo'yicha title
  String _getTitle(String language, {required bool isRankUp}) {
    switch (language) {
      case 'uz':
        return isRankUp ? 'Tabriklaymiz!' : 'Reyting o\'zgardi';
      case 'ru':
        return isRankUp ? 'Поздравляем!' : 'Рейтинг изменился';
      case 'en':
        return isRankUp ? 'Congratulations!' : 'Ranking Changed';
      default:
        return isRankUp ? 'Tabriklaymiz!' : 'Reyting o\'zgardi';
    }
  }

  /// Til bo'yicha body
  String _getBody(String language, {
    required int oldRank,
    required int newRank,
    required bool isRankUp,
  }) {
    final oldOrin = _getOrinText(oldRank, language);
    final newOrin = _getOrinText(newRank, language);
    
    switch (language) {
      case 'uz':
        return isRankUp
            ? 'Siz leaderboard\'da $oldOrin $newOrin ko\'tarildingiz! 🚀'
            : 'Siz leaderboard\'da $oldOrin $newOrin tushdingiz. Yangi retsept qo\'shing! 💪';
      case 'ru':
        return isRankUp
            ? 'Вы поднялись с $oldOrin на $newOrin место в рейтинге! 🚀'
            : 'Вы опустились с $oldOrin на $newOrin место. Добавьте новый рецепт! 💪';
      case 'en':
        return isRankUp
            ? 'You moved up from $oldOrin to $newOrin in the leaderboard! 🚀'
            : 'You dropped from $oldOrin to $newOrin. Add a new recipe! 💪';
      default:
        return isRankUp
            ? 'Siz leaderboard\'da $oldOrin $newOrin ko\'tarildingiz! 🚀'
            : 'Siz leaderboard\'da $oldOrin $newOrin tushdingiz. Yangi retsept qo\'shing! 💪';
    }
  }

  /// O'rin tekstini formatlash
  String _getOrinText(int rank, String language) {
    switch (language) {
      case 'uz':
        return '$rank-o\'rindan';
      case 'ru':
        return '$rank-го';
      case 'en':
        return '#$rank';
      default:
        return '$rank-o\'rindan';
    }
  }

  /// Cleanup
  Future<void> dispose() async {
    _initialized = false;
  }
}
