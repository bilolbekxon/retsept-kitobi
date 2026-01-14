# 🔍 Rasm yuklanmayapti - Debug

## Muammo:
Recipe qo'shganda rasm tanlanadi, lekin list'da icon ko'rinadi (rasm emas).

## Mumkin bo'lgan sabablar:

### 1. Firebase Storage Permissions ❌
Firebase console'da storage ruxsatlari to'g'ri sozlanmagan.

**Yechim:**
```
Firebase Console → Storage → Rules

rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### 2. Internet ulanishi ❌
Rasm yuklanayotganda internet yo'q.

**Test qilish:**
- Internet ulanganligini tekshiring
- Firebase Console'ga kirib ko'ring

### 3. Rasm fayl hajmi katta ❌
Rasm juda katta (10MB+)

**Yechim:**
Kod allaqachon siqadi:
```dart
maxWidth: 1920,
maxHeight: 1920,
imageQuality: 85,
```

### 4. Xatolik log'da ❌
Console'da xatolik ko'rinishi kerak

## ✅ Debug qo'shamiz:

FirestoreService'da log'lar mavjud:
```dart
print('📸 Uploading image...');
print('✅ Image uploaded: $imageUrl');
```

## 🔍 Tekshirish qadamlari:

### 1. Log'larni tekshiring:
```bash
flutter run
```

Keyin recipe qo'shing va consoleda quyidagilarni qidiring:
```
📝 Adding recipe for user: ...
📸 Uploading image...
✅ Image uploaded: https://...
```

### 2. Firebase Console tekshirish:
```
1. console.firebase.google.com ga kiring
2. Storage → Files ga o'ting
3. recipe_images papkasi bormi?
4. Ichida rasmlar bormi?
```

### 3. Firestore tekshirish:
```
1. Firestore Database ga o'ting
2. users → [userId] → recipes ga o'ting
3. Recipe document'ni oching
4. imageUrl field'i bormi?
5. To'liq URL bormi?
```

## 🛠️ Tuzatish:

### Agar Storage permissions muammosi bo'lsa:

**firestore.rules faylini yangilang:**
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

**storage.rules faylini yangilang:**
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /recipe_images/{userId}/{imageId} {
      allow read: if true;  // Hamma o'qiy oladi
      allow write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

### Agar internet muammosi bo'lsa:
- WiFi yoki Mobile data yoqing
- VPN o'chiring
- Firebase reachable ekanligini tekshiring

### Agar kod muammosi bo'lsa:
- Log'larni o'qing
- Xatolik message'larini ko'ring
- StackTrace'ni o'qing

## 📱 Test qilish:

1. **Internet tekshirish:**
   ```
   Settings → Connectivity Test → Test qiling
   ```

2. **Firebase tekshirish:**
   ```
   Firebase Console → Storage → Files
   recipe_images papkasi mavjudmi?
   ```

3. **Recipe qo'shish:**
   ```
   - Yangi recipe qo'shing
   - Rasm tanlang (kichik rasm)
   - Saqlang
   - Log'larni o'qing
   ```

4. **List'ni tekshirish:**
   ```
   - Recipe list'ga qaytish
   - Icon yoki rasm ko'rinadi?
   - Detail'ga bosing
   - Rasm ko'rinadimi?
   ```

## 🎯 Eng keng tarqalgan muammo:

**Firebase Storage ruxsatlari to'g'ri emas!**

Firebase Console → Storage → Rules:
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

Bu qoidani qo'ying va **Publish** bosing!

---

**Keyin qayta test qiling:**
```bash
cd C:\Users\bilol\OneDrive\Desktop\apk
flutter run
```

Log'larda quyidagilarni qidiring:
- `📸 Uploading image...`
- `✅ Image uploaded: ...`
- Yoki xatolik message

Xatolik bo'lsa, screenshotini yuboring! 📸
