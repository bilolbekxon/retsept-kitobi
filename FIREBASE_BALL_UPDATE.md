# 🔥 FIREBASE'DAN BALL YANGILASH

## USUL 1: Firebase Console (Eng Oson) ⭐

### 1. Firebase Console'ga Kiring:
```
https://console.firebase.google.com
```

### 2. Loyihangizni Tanlang

### 3. Firestore Database → Data

### 4. ratings Collection'ni Oching

### 5. O'z User ID'ngizni Toping:
```
ratings → (sizning userId) → Edit
```

### 6. Quyidagi Fieldlarni O'zgartiring:

```
┌─────────────────────┬──────────┬──────────┐
│ Field               │ Hozir    │ Yangi    │
├─────────────────────┼──────────┼──────────┤
│ weeklyPoints        │ 100      │ 10000    │ ← Bu hafta
│ totalPoints         │ 100      │ 50000    │ ← Jami
│ recipeCount         │ 1        │ 100      │ ← (ixtiyoriy)
│ weeklyRecipeCount   │ 1        │ 50       │ ← (ixtiyoriy)
└─────────────────────┴──────────┴──────────┘
```

### 7. Save → ✅ Tayyor!

**Ilova avtomatik yangilanadi (real-time)!**

---

## USUL 2: Firebase Console - Screenshot Qo'llanma

### Qadamma-Qadam:

```
1. 🌐 Browser'da: https://console.firebase.google.com
2. 🎯 Loyihangizni bosing
3. 🗄️ "Firestore Database" ni bosing
4. 📊 "Data" tabini tanlang
5. 📁 "ratings" collection'ni bosing
6. 👤 O'z user ID'ngizni toping va bosing
7. ✏️ "weeklyPoints" ustiga bosing → Edit
8. 🔢 Yangi qiymat kiriting (masalan: 10000)
9. ✅ "Save" bosing
10. 🔄 Ilova avtomatik yangilanadi!
```

---

## USUL 3: Code Orqali (Advanced)

Agar kod orqali yangilash kerak bo'lsa:

### Fayl Yaratildi:
```
lib/utils/firebase_points_updater.dart
```

### Qanday Ishlatish:

#### 1. Import qiling:
```dart
import 'package:apk/utils/firebase_points_updater.dart';
```

#### 2. Ishlatish:

**A) To'g'ridan-to'g'ri yangilash:**
```dart
final updater = FirebasePointsUpdater();

await updater.updateUserPoints(
  userId: 'your_user_id',
  weeklyPoints: 10000,
  totalPoints: 50000,
);
```

**B) Ball qo'shish:**
```dart
await updater.addPoints(
  userId: 'your_user_id',
  pointsToAdd: 5000, // +5000 ball
);
```

**C) Ball kamaytirish:**
```dart
await updater.subtractPoints(
  userId: 'your_user_id',
  pointsToSubtract: 1000, // -1000 ball
);
```

**D) Hozirgi ballarni ko'rish:**
```dart
final points = await updater.getCurrentPoints(
  userId: 'your_user_id',
);
print('Weekly: ${points['weeklyPoints']}');
print('Total: ${points['totalPoints']}');
```

**E) Reset (0 ga qaytarish):**
```dart
await updater.resetPoints(
  userId: 'your_user_id',
);
```

---

## 🔍 USER ID'NI TOPISH

### Usul 1: Firebase Console
```
1. Firestore → users collection
2. Emailingiz bilan qidiring
3. Document ID = User ID
```

### Usul 2: Ilovada
```dart
final userId = FirebaseAuth.instance.currentUser?.uid;
print('My User ID: $userId');
```

### Usul 3: Ilova Debug
Settings ekraniga debug info qo'shish:
```dart
Text('User ID: ${_authService.currentUser?.uid}')
```

---

## 💡 MASLAHATLAR

### 1. **Hozirgi Ballni Ko'ring:**
Firebase Console'da hozirgi qiymatlarni yozib qo'ying, keyin o'zgartiring.

### 2. **weeklyPoints va totalPoints:**
- `weeklyPoints`: Bu hafta ballar (har dushanba reset)
- `totalPoints`: Jami ballar (hech qachon reset bo'lmaydi)

### 3. **Rank Avtomatik Yangilanadi:**
Ball o'zgargandan keyin rank avtomatik hisoblana ketadi.

### 4. **Real-time:**
Firebase'dan o'zgartirsangiz, ilova darhol yangilanadi. Restart kerak emas!

---

## ⚠️ EHTIYOT BO'LING!

### ❌ Qilmang:
- Boshqa foydalanuvchilarning ballini o'zgartirish
- Juda katta raqamlar (masalan: 999999999)
- weeklyPoints > totalPoints (mantiqsiz)

### ✅ Qiling:
- Faqat o'z ballingizni o'zgartiring
- Mantiqiy raqamlar (100, 1000, 10000)
- weeklyPoints <= totalPoints

---

## 🎯 MISOLLAR

### Test 1: 10,000 Ball
```
Firebase Console:
weeklyPoints: 10000
totalPoints: 10000

Natija:
Leaderboard'da #1 bo'lishingiz mumkin!
```

### Test 2: Jami 50,000 Ball
```
Firebase Console:
weeklyPoints: 5000
totalPoints: 50000

Natija:
Bu hafta: 5000 ball (#10 atrofida)
Jami: 50000 ball (#1 bo'lishingiz mumkin)
```

### Test 3: Reset
```
Firebase Console:
weeklyPoints: 0
totalPoints: 0

Natija:
Boshidan boshlash
```

---

## 📊 STRUKTURА

```
Firestore:
  └── ratings/
      └── {userId}/
          ├── username: "SuperUser"
          ├── avatarUrl: "assets/avatars/avatar1.png"
          ├── weeklyPoints: 10000    ← Bu yerga!
          ├── totalPoints: 50000     ← Bu yerga!
          ├── recipeCount: 100
          ├── weeklyRecipeCount: 50
          ├── rank: 1
          └── lastUpdated: timestamp
```

---

## 🚀 TEZKOR YO'RIQNOMA

### Eng Tez Usul (30 sekund):

1. ✅ https://console.firebase.google.com
2. ✅ Loyihangizni tanlang
3. ✅ Firestore → Data
4. ✅ ratings → (sizning ID) → Edit
5. ✅ weeklyPoints: 10000
6. ✅ totalPoints: 50000
7. ✅ Save
8. ✅ Ilovada ko'ring!

---

## 📸 SCREENSHOT KERAKMI?

Agar Firebase Console'da qanday qilishni screenshot bilan ko'rsatish kerak bo'lsa, ayting!

---

**Versiya**: 1.5.0  
**Sana**: 2025-01-03  
**Usul**: Firebase Console (Manual)

---

## 💬 QAYSI USULNI TANLAYSIZ?

1. **Firebase Console** ← Eng oson! (30 sekund)
2. **Test App ichida** ← Settings → Test → Ball Qo'shish
3. **Code orqali** ← Advanced, dasturchilar uchun

**Tavsiya**: Firebase Console ishlatishni tavsiya qilaman - eng tez va xavfsiz! 🔥✅
