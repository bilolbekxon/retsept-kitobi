# Firebase Security Rules - Yangilangan Versiya

## ⚠️ Muhim: Permission-denied xatosi tuzatildi!

Agar `[cloud_firestore/permission-denied]` xatosi yuz bersa, quyidagi rules'ni Firebase Console'ga qo'shing.

## 🔥 Firestore Security Rules

Firebase Console → Firestore Database → Rules ga quyidagi qoidalarni qo'shing:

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

## 📝 Qanday qo'shish:

1. https://console.firebase.google.com ga kiring
2. Loyihangizni tanlang (`apk`)
3. Sol menuda **Firestore Database** → **Rules** ga o'ting
4. Yuqoridagi kodni **copy-paste** qiling
5. **Publish** tugmasini bosing (yashil tugma)

## ✅ Nima o'zgardi?

### Eski muammo:
```
❌ Ball qo'shishda xatolik: [cloud_firestore/permission-denied]
```

### Yangi hal:
- ✅ `users/{userId}` - to'liq read/write ruxsati
- ✅ `users/{userId}/pointsHistory/` - ball tarixi uchun ruxsat
- ✅ `users/{userId}/milestones/` - milestone'lar uchun ruxsat
- ✅ `users/{userId}/recipes/` - retseptlar uchun ruxsat

## 🔐 Xavfsizlik Qoidalari:

| Collection | O'qish | Yozish |
|-----------|--------|--------|
| `users/{userId}` | ✅ O'zi | ✅ O'zi |
| `publicProfiles/{userId}` | ✅ Hamma | ✅ O'zi |
| `ratings/{userId}` | ✅ Hamma | ✅ O'zi |
| `weeklyHistory/*` | ✅ Hamma | ✅ Authenticated |
| `settings/{userId}` | ✅ O'zi | ✅ O'zi |

## 🧪 Test qilish:

Firebase Console'da rules'ni test qilishingiz mumkin:

1. Firebase Console → Firestore → Rules
2. **Simulator** tab'ini oching
3. Quyidagi query'larni sinab ko'ring:

### Test 1: O'z ma'lumotlarini o'qish
```
Location: /users/NFeFTgYjSab5Sj7M74kyV1O7ANx1
Type: get
Auth: Simulated (uid: NFeFTgYjSab5Sj7M74kyV1O7ANx1)
```
**Natija:** ✅ Allowed

### Test 2: Ball qo'shish
```
Location: /users/NFeFTgYjSab5Sj7M74kyV1O7ANx1/pointsHistory/test123
Type: create
Auth: Simulated (uid: NFeFTgYjSab5Sj7M74kyV1O7ANx1)
```
**Natija:** ✅ Allowed

### Test 3: Boshqa foydalanuvchi ma'lumotlarini o'qish
```
Location: /users/other_user_id
Type: get
Auth: Simulated (uid: NFeFTgYjSab5Sj7M74kyV1O7ANx1)
```
**Natija:** ❌ Denied (To'g'ri!)

## 🚨 Muhim Eslatmalar:

1. **Publish'ni unutmang!** Rules'ni yozgandan keyin albatta **Publish** tugmasini bosing.
2. **Test mode'dan o'ting:** Agar rules hali ham test mode'da bo'lsa, yuqoridagi production rules'ga o'ting.
3. **Hot reload:** Rules o'zgargandan keyin ilova avtomatik yangilanadi, qayta ishga tushirish shart emas.

## 📱 Flutter kodida tekshirish:

Agar yana xato bo'lsa, `points_service.dart` da quyidagicha tekshiring:

```dart
try {
  await _pointsService.addRecipePoints(userId);
  print('✅ Ball muvaffaqiyatli qo\'shildi');
} catch (e) {
  print('❌ Xatolik: $e');
  // Agar permission-denied bo'lsa, Firebase Rules'ni tekshiring
}
```

## 🎯 Natija:

Bu yangi rules bilan:
- ✅ Ball qo'shish ishlaydi
- ✅ Retsept qo'shish ishlaydi
- ✅ Milestone tekshirish ishlaydi
- ✅ Ball tarixi saqlanadi
- ✅ Xavfsizlik ta'minlangan

## 📞 Yordam kerakmi?

Agar hali ham muammo bo'lsa:
1. Firebase Console → Firestore → Rules → Logs ga o'ting
2. So'nggi error'larni ko'ring
3. Qaysi rule rad etilganini aniqlang
4. Menga screenshot yuboring!
