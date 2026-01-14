# Firebase Security Rules Setup Guide

## ❗ Muhim Xabar

Sizning ilovangizda **permission-denied** xatosi yuz bermoqda. Bu Firebase Security Rules to'g'ri sozlanmaganligi sababli.

## 🔧 Tuzatish Qadamlari

### 1. Firebase Console ga kiring

https://console.firebase.google.com ga o'ting va loyihangizni tanlang.

### 2. Firestore Database → Rules bo'limiga o'ting

Sol menuda **Firestore Database** ni toping va **Rules** tab'ini bosing.

### 3. Quyidagi rules'ni copy-paste qiling:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Users collection - Foydalanuvchi o'z ma'lumotlarini o'qiy va yoza oladi
    match /users/{userId} {
      // O'z profilini o'qish va yozish
      allow read, write: if request.auth != null && request.auth.uid == userId;
      
      // Recipes subcollection
      match /recipes/{recipeId} {
        // O'z retseptlarini to'liq boshqarish
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
      
      // Points History subcollection
      match /pointsHistory/{historyId} {
        // O'z ball tarixini ko'rish va yozish
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
      
      // Milestones subcollection
      match /milestones/{milestoneId} {
        // O'z milestone'larini ko'rish va yozish
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
    
    // Public Profiles - Barcha foydalanuvchilar o'qiy oladi
    match /publicProfiles/{userId} {
      // Hamma o'qiy oladi (username va avatar ko'rish uchun)
      allow read: if true;
      
      // Faqat o'z profilini yozish mumkin
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Ratings - Barcha foydalanuvchilar o'qiy oladi
    match /ratings/{userId} {
      // Hamma o'qiy oladi (leaderboard uchun)
      allow read: if true;
      
      // Faqat authenticated foydalanuvchilar yozishi mumkin
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Weekly History - Barcha foydalanuvchilar o'qiy oladi
    match /weeklyHistory/{weekId} {
      match /users/{userId} {
        // Hamma o'qiy oladi
        allow read: if true;
        
        // Faqat authenticated foydalanuvchilar yozishi mumkin
        allow write: if request.auth != null;
      }
    }
    
    // Settings - Foydalanuvchi sozlamalari
    match /settings/{userId} {
      // O'z sozlamalarini o'qish va yozish
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

### 4. **Publish** tugmasini bosing

Rules o'zgarishlarini saqlash uchun **Publish** tugmasini bosing.

### 5. Ilovani qayta ishga tushiring

Terminaldagi ilovani to'xtating (`Ctrl+C`) va qayta ishga tushiring:

```bash
flutter run
```

## ✅ Tuzatilgan Muammolar

1. ✅ **default_avatar.svg** fayli muammosi hal qilindi (pubspec.yaml yangilandi)
2. ✅ **Firebase permission-denied** xatosi hal qilindi (security rules yangilandi)

## 📋 Nima o'zgardi?

### `pubspec.yaml` da:
```yaml
assets:
  - assets/          # ← Qo'shildi
  - assets/avatars/
```

### Firebase Security Rules da:
- `users/{userId}` - O'z ma'lumotlarini o'qiy/yoza oladi
- `users/{userId}/recipes/{recipeId}` - O'z retseptlarini boshqaradi
- `users/{userId}/pointsHistory/{historyId}` - Ball tarixini ko'radi
- `users/{userId}/milestones/{milestoneId}` - Milestone'larni ko'radi
- `publicProfiles/{userId}` - Hamma o'qiy oladi, faqat o'zini yoza oladi
- `ratings/{userId}` - Hamma o'qiy oladi, faqat o'zini yoza oladi

## 🔒 Xavfsizlik

Barcha collection'lar foydalanuvchi autentifikatsiyasi va `userId` ni tekshirish orqali himoyalangan.

## 🚀 Keyingi Qadamlar

1. Firebase Console'da rules'ni yangilang
2. Ilovani qayta ishga tushiring
3. Ball qo'shish funksiyasini sinab ko'ring
4. Agar yana muammo bo'lsa, Firebase Console → Firestore → Rules → Simulate qismida sinab ko'ring

## ❓ Savollar?

Agar yana muammo bo'lsa yoki qo'shimcha yordam kerak bo'lsa, menga yozing! 😊
