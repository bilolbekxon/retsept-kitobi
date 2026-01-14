# 🔔 Push Notifications - Achievement System

## 📋 Umumiy Ma'lumot

Achievement (yutuq) tizimi foydalanuvchilarga turli vazifalarni bajarishlari uchun mukofotlar beradi va push notification orqali xabar beradi.

## 🎯 Achievement Turlari

### 1. 📝 Retsept Milestone'lari
Har 5 ta retsept qo'shganda:
- **5 retsept** - ✨ +1000 ball
- **10 retsept** - 🌟 +1000 ball
- **15 retsept** - ⭐ +1000 ball
- **25 retsept** - 💎 +1000 ball
- **50 retsept** - 🏆 +1000 ball

### 2. 💰 Ball Milestone'lari
Umumiy ball yig'ilganda:
- **1,000 ball** - 💳 +100 ball bonus
- **5,000 ball** - 💴 +500 ball bonus
- **10,000 ball** - 💵 +1,000 ball bonus
- **25,000 ball** - 💸 +2,500 ball bonus
- **50,000 ball** - 💰 +5,000 ball bonus

### 3. 🔥 Streak Achievement'lari
Ketma-ket kunlik kirish:
- **7 kun** - ✨ +100 ball
- **30 kun** - ⚡ +500 ball
- **100 kun** - 🌟 +2,000 ball
- **365 kun** - 🔥 +5,000 ball

### 4. 🏆 Leaderboard Achievement'lari
Reytingda yuqori o'rinlarga chiqish:
- **Top 1** - 🥇 +1,000 ball
- **Top 3** - 🥈 +500 ball
- **Top 10** - 🥉 +250 ball

## 📱 Notification Formati

### Android Notification
```
📱 Title: 🎉 Yangi yutuq ochildi!
📝 Body: ✨ 5 ta retsept qo'shildi! - +1000 ball
📊 Summary: +1000 ball olasiz
```

### iOS Notification
```
📱 Title: 🎉 Yangi yutuq ochildi!
📝 Body: ✨ 5 ta retsept qo'shildi! - +1000 ball
```

## 🌍 Ko'p Tillilik (Localization)

### Uzbek (uz)
- Title: "🎉 Yangi yutuq ochildi!"
- Body: "✨ 5 ta retsept qo'shildi! - +1000 ball"

### Russian (ru)
- Title: "🎉 Новое достижение!"
- Body: "✨ Добавлено 5 рецептов! - +1000 очков"

### English (en)
- Title: "🎉 Achievement Unlocked!"
- Body: "✨ 5 Recipes Added! - +1000 points"

## 💻 Kod Implementatsiyasi

### 1. Service Initialization
```dart
// main.dart yoki app.dart da
final achievementNotification = AchievementNotificationService();
await achievementNotification.initialize();
```

### 2. Retsept Milestone Notification
```dart
// points_service.dart da avtomatik ishlaydi
await _achievementNotification.showMilestoneAchievement(
  userId: userId,
  recipesCount: 5,
  points: 1000,
  language: 'uz',
);
```

### 3. Ball Milestone Notification
```dart
// Ball qo'shilganda avtomatik tekshiriladi
await _achievementNotification.showPointsMilestone(
  userId: userId,
  totalPoints: 1000,
  language: 'uz',
);
```

### 4. Streak Notification
```dart
// Har kungi kirish tekshirilganda
await _achievementNotification.showStreakAchievement(
  userId: userId,
  streakDays: 7,
  language: 'uz',
);
```

### 5. Leaderboard Notification
```dart
// Rating service'da
await _achievementNotification.showLeaderboardAchievement(
  userId: userId,
  rank: 1,
  language: 'uz',
);
```

## 🗄️ Database Struktura

### Achievement Document
```
/users/{userId}/achievements/{achievementId}
{
  "title": "5 ta retsept qo'shildi!",
  "description": "Siz 5 ta mazali retsept qo'shdingiz. Ajoyib!",
  "points": 1000,
  "unlockedAt": Timestamp,
  "seen": false
}
```

### Achievement ID Format
- Retsept: `milestone_5`, `milestone_10`, `milestone_15`
- Ball: `points_1000`, `points_5000`, `points_10000`
- Streak: `streak_7`, `streak_30`, `streak_100`
- Leaderboard: `leaderboard_top_1`, `leaderboard_top_3`

## 📊 Flow Diagram

```
User Action → Points Service → Achievement Check → Notification
     ↓              ↓                  ↓                ↓
Add Recipe → +100 points → 5 recipes? → 🎉 Notification
                              ↓
                         +1000 bonus
```

## 🔧 Setup Qadamlari

### 1. Firebase Cloud Messaging Setup
```yaml
# pubspec.yaml
dependencies:
  firebase_messaging: ^15.1.5
  flutter_local_notifications: ^18.0.1
```

### 2. Android Setup
```xml
<!-- android/app/src/main/AndroidManifest.xml -->
<meta-data
    android:name="com.google.firebase.messaging.default_notification_channel_id"
    android:value="achievement_channel" />
```

### 3. iOS Setup
```
Request permission in AppDelegate.swift
```

### 4. Initialize Service
```dart
// main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  
  final achievementNotification = AchievementNotificationService();
  await achievementNotification.initialize();
  
  runApp(MyApp());
}
```

## ✅ Test Qilish

### Manual Test
```dart
// Test uchun
final service = AchievementNotificationService();
await service.initialize();

await service.showMilestoneAchievement(
  userId: 'test_user',
  recipesCount: 5,
  points: 1000,
  language: 'uz',
);
```

### Expected Result
```
✅ Achievement notification ko'rsatildi: 5 ta retsept qo'shildi!
```

## 🐛 Debug

### Notification ko'rinmasa:
1. Permission tekshirish:
```dart
final settings = await FirebaseMessaging.instance.requestPermission();
print('Permission: ${settings.authorizationStatus}');
```

2. Log tekshirish:
```bash
I/flutter: ✅ Achievement Notification Service initialized
I/flutter: ✅ Achievement notification ko'rsatildi: ...
```

3. Android Notification Settings:
- Settings → Apps → Your App → Notifications
- "Achievement" channel enabled bo'lishi kerak

## 📈 Statistics

Achievement statistikasini olish:
```dart
Stream<List<Map<String, dynamic>>> getAchievements(String userId) {
  return FirebaseFirestore.instance
      .collection('users')
      .doc(userId)
      .collection('achievements')
      .orderBy('unlockedAt', descending: true)
      .snapshots()
      .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
}
```

## 🎨 UI Integration

### Achievement Badge
```dart
StreamBuilder(
  stream: getUnseenAchievementsCount(userId),
  builder: (context, snapshot) {
    final count = snapshot.data ?? 0;
    if (count > 0) {
      return Badge(
        label: Text('$count'),
        child: Icon(Icons.emoji_events),
      );
    }
    return Icon(Icons.emoji_events);
  },
)
```

### Achievement List Screen
```dart
// Barcha achievement'larni ko'rsatish
class AchievementsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    
    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: getAchievements(userId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }
        
        final achievements = snapshot.data!;
        return ListView.builder(
          itemCount: achievements.length,
          itemBuilder: (context, index) {
            final achievement = achievements[index];
            return ListTile(
              leading: Text(achievement['emoji'], style: TextStyle(fontSize: 32)),
              title: Text(achievement['title']),
              subtitle: Text(achievement['description']),
              trailing: Text('+${achievement['points']}'),
            );
          },
        );
      },
    );
  }
}
```

## 🚀 Next Steps

1. ✅ Achievement notification service yaratildi
2. ⏳ Leaderboard UI (keyingi qadam)
3. ⏳ Daily challenges (keyingi qadam)

## 📞 Support

Muammo yuzaga kelsa:
1. Log'larni tekshiring
2. Permission'larni tasdiqlang
3. Firebase Console'da notification test qiling

---

**Created:** 2025-01-05
**Version:** 1.0
**Status:** ✅ Ready
