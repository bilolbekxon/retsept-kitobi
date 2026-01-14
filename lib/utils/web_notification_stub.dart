/// Web platform uchun NotificationService stub
/// Web'da push notifications ishlamaydi, shuning uchun bo'sh class
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  Future<void> initialize(String userId) async {
    // Web'da notifications mavjud emas
    print('⚠️ Notifications are not available on web platform');
  }

  Future<void> dispose() async {
    // Bo'sh
  }
}
