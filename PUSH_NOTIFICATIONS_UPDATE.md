# 🔔 LEADERBOARD PUSH NOTIFICATIONS - Update Log

## 📅 Sana: 2025-01-04

## ✅ QILGAN ISHLARIM

### 1. Push Notification Tizimi Qo'shildi
- ✅ Firebase Cloud Messaging (FCM) integratsiyasi
- ✅ Flutter Local Notifications qo'shildi
- ✅ NotificationService yaratildi
- ✅ Leaderboard o'zgarishlarini kuzatish
- ✅ Rank ko'tarilganda/tushganda xabar yuborish

### 2. NotificationService Funksiyalari
- ✅ `initialize()` - FCM'ni sozlash va permission olish
- ✅ `sendRankChangeNotification()` - Rank o'zgarganda xabar yuborish
- ✅ 3 tilda xabarlar (O'zbekcha, Русский, English)
- ✅ Foreground va Background notifications

### 3. RatingService Yangilandi
- ✅ `updateRankings()` funksiyasi rank o'zgarishlarini kuzatadi
- ✅ Eski va yangi ranklarni taqqoslaydi
- ✅ O'zgarish bo'lsa notification yuboradi

### 4. Main.dart'ga Initialization Qo'shildi
- ✅ User login bo'lganda notifications avtomatik ishga tushadi
- ✅ AuthStateChanges'ni kuzatadi

---

## 🎨 NOTIFICATION DIZAYNI

### Rank Ko'tarilganda (Rank Up):
```
┌────────────────────────────────────────┐
│  🎉 Tabriklaymiz!                      │
│                                        │
│  Siz leaderboard'da 5-o'rindan         │
│  3-o'ringa ko'tarildingiz! 🚀          │
└────────────────────────────────────────┘
```

### Rank Tushganda (Rank Down):
```
┌────────────────────────────────────────┐
│  📊 Reyting o'zgardi                   │
│                                        │
│  Siz leaderboard'da 3-o'rindan         │
│  5-o'ringa tushdingiz. Yangi retsept   │
│  qo'shing! 💪                          │
└────────────────────────────────────────┘
```

---

## 🔧 TEXNIK DETALI

### Paketlar Qo'shildi:
```yaml
dependencies:
  firebase_messaging: ^15.1.4
  flutter_local_notifications: ^18.0.1
```

### NotificationService Struktura:
```dart
class NotificationService {
  final FirebaseMessaging _messaging;
  final FlutterLocalNotificationsPlugin _localNotifications;
  
  // FCM Token olish va saqlash
  Future<void> initialize(String userId);
  
  // Foreground message handler
  void _handleForegroundMessage(RemoteMessage message);
  
  // Background message handler
  void _handleBackgroundMessage(RemoteMessage message);
  
  // Rank o'zgarishi xabari
  Future<void> sendRankChangeNotification({
    required String userId,
    required int oldRank,
    required int newRank,
    required String language,
  });
}
```

### RatingService Integration:
```dart
Future<void> updateRankings() async {
  for (var doc in ratingsSnapshot.docs) {
    final oldRank = oldRating.rank;
    final newRank = rank;
    
    // Agar rank o'zgargan bo'lsa
    if (oldRank != 0 && oldRank != newRank) {
      _notificationService.sendRankChangeNotification(
        userId: doc.id,
        oldRank: oldRank,
        newRank: newRank,
        language: language,
      );
    }
  }
}
```

### Main.dart Initialization:
```dart
FirebaseAuth.instance.authStateChanges().listen((user) {
  if (user != null) {
    NotificationService().initialize(user.uid);
  }
});
```

---

## 📋 XABAR TARJIMALARI

### O'zbekcha:
| Holat | Title | Body |
|-------|-------|------|
| Ko'tarildi | 🎉 Tabriklaymiz! | Siz leaderboard'da 5-o'rindan 3-o'ringa ko'tarildingiz! 🚀 |
| Tushdi | 📊 Reyting o'zgardi | Siz leaderboard'da 3-o'rindan 5-o'ringa tushdingiz. Yangi retsept qo'shing! 💪 |

### Русский:
| Holat | Title | Body |
|-------|-------|------|
| Ko'tarildi | 🎉 Поздравляем! | Вы поднялись с 5-го на 3-е место в рейтинге! 🚀 |
| Tushdi | 📊 Рейтинг изменился | Вы опустились с 3-го на 5-е место. Добавьте новый рецепт! 💪 |

### English:
| Holat | Title | Body |
|-------|-------|------|
| Ko'tarildi | 🎉 Congratulations! | You moved up from #5 to #3 in the leaderboard! 🚀 |
| Tushdi | 📊 Ranking Changed | You dropped from #3 to #5. Add a new recipe! 💪 |

---

## 🎯 QANDAY ISHLAYDI

### Flow Diagrammasi:
```
1. Foydalanuvchi retsept qo'shadi
   ↓
2. RatingService.addRecipePoints() - ball qo'shiladi
   ↓
3. RatingService.updateRankings() - ranklar yangilanadi
   ↓
4. Har bir foydalanuvchi uchun:
   - Eski rank vs Yangi rank taqqoslanadi
   - Agar farq bor bo'lsa → Notification yuboriladi
   ↓
5. NotificationService.sendRankChangeNotification()
   - User tilini oladi (uz/ru/en)
   - FCM Token'ni tekshiradi
   - Notification enabled bo'lsa → Xabar yuboradi
   ↓
6. Foydalanuvchi telefonida xabar ko'rinadi! 🔔
```

---

## 🧪 TEST QILISH

### Manual Test:
```bash
# 1. Paketlarni o'rnatish
flutter pub get

# 2. App'ni run qilish
flutter run

# 3. Test scenariysi:
1. Ikkita akkaunt yarating (A va B)
2. A akkaunt bilan retsept qo'shing
3. B akkaunt bilan ham retsept qo'shing
4. A akkaunt'ning ranki o'zgarishi kerak
5. A akkaunt'ga notification kelishi kerak! ✅
```

### Permission Tekshirish:
```dart
// Settings'da notifications enabled bo'lishi kerak
final notificationsEnabled = userData['notifications'] ?? true;

// FCM Token saqlangan bo'lishi kerak
final fcmToken = userData['fcmToken'];
```

---

## ⚠️ MUHIM ESLATMALAR

### 1. Firebase Console Setup:
- Firebase Console → Cloud Messaging
- Server Key'ni olish (API qilish uchun)
- Android: google-services.json yangilangan bo'lishi kerak
- iOS: APNs setup qilish kerak

### 2. Permission:
- Android: Avtomatik
- iOS: User'dan permission so'raladi
- Web: Browser notification permission

### 3. FCM Token:
- Token Firestore'da `users/{userId}/fcmToken` da saqlanadi
- Token refresh bo'lganda avtomatik yangilanadi
- Logout qilganda token o'chirilmaydi (keyingi kirish uchun)

### 4. Notification Settings:
- User Settings'da notifications on/off qilish mumkin
- Off bo'lsa, FCM token bor bo'lsa ham xabar yuborilmaydi

---

## 🚀 DEPLOYMENT

### Pre-deployment Checklist:
- [x] `firebase_messaging` o'rnatildi
- [x] `flutter_local_notifications` o'rnatildi
- [x] NotificationService yaratildi
- [x] RatingService integratsiya qilindi
- [x] Main.dart'da initialization
- [ ] Firebase Console'da Cloud Messaging yoqilgan
- [ ] Android: google-services.json yangilangan
- [ ] iOS: APNs sozlangan
- [ ] Test qilindi

---

## 🔮 KELAJAK UCHUN

### Yaxshilashlar:
- [ ] Weekly summary notifications (hafta oxirida)
- [ ] New recipe notifications (do'stlar retsept qo'shganda)
- [ ] Achievement notifications (yutuqlar)
- [ ] Direct messaging (chat) notifications
- [ ] Scheduled notifications (eslatmalar)

### Advanced Features:
- [ ] Push notification analytics
- [ ] A/B testing notifications
- [ ] Personalized notifications
- [ ] Rich notifications (rasm bilan)
- [ ] Action buttons (tez javoblar)

---

## 📱 ANDROID SETUP

### 1. AndroidManifest.xml:
```xml
<manifest>
  <application>
    <!-- FCM -->
    <meta-data
      android:name="com.google.firebase.messaging.default_notification_channel_id"
      android:value="leaderboard_channel" />
  </application>
</manifest>
```

### 2. Permissions (avtomatik qo'shiladi):
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
```

---

## 🍎 iOS SETUP

### 1. AppDelegate.swift:
```swift
import UIKit
import Flutter
import Firebase

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
    }
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

### 2. Info.plist:
```xml
<key>FirebaseAppDelegateProxyEnabled</key>
<false/>
```

---

**Status**: ✅ TAYYOR (Testing kerak)  
**Versiya**: 1.8.0  
**Muallif**: Claude + Bilol  
**Sana**: 2025-01-04

---

## 📸 SCREENSHOTS

### Settings'da Notifications:
- Toggle button (On/Off)
- Description: "Push bildirishnomalarni yoqish"

### Notification Example:
- Title: "🎉 Tabriklaymiz!"
- Body: "Siz leaderboard'da 5-o'rindan 3-o'ringa ko'tarildingiz! 🚀"
- Icon: App icon
- Sound: Default

---

Keyingi bosqich: Firebase Console'da Cloud Messaging'ni yoqish va test qilish! 🔥
