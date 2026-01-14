# 🚀 Tezkor Test - Rasm Yuklash

## 1️⃣ Firebase Storage Rules Tekshirish

**Firebase Console'ga boring:**
```
https://console.firebase.google.com
```

**Loyihangizni tanlang → Storage → Rules**

**Quyidagi qoidani qo'ying:**
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

**PUBLISH bosing!** ⚠️

---

## 2️⃣ Test Qilish

### Ilovani ishga tushiring:
```bash
cd C:\Users\bilol\OneDrive\Desktop\apk
flutter run
```

### Yangi recipe qo'shing:
1. ➕ tugmasini bosing
2. 📷 Rasm qo'shing (kichik rasm tanlang)
3. Ma'lumotlarni to'ldiring
4. 💾 Saqlang

### Log'larni kuzating:
```
📝 Adding recipe for user: ...
📸 Uploading image...
✅ Image uploaded: https://firebasestorage...
💾 Saving recipe to Firestore...
✅ Recipe saved successfully
```

---

## 3️⃣ Natijani Tekshirish

### A) Recipe List'da:
- Recipe kartochkasini oching
- Rasm ko'rinadimi? ✅
- Yoki icon? ❌

### B) Recipe Detail'da:
- Recipe'ni oching
- Ustidagi rasmni tekshiring
- To'liq ekranda rasm ko'rinadimi?

### C) Firebase Console'da:
```
Storage → Files → recipe_images → [userId] → 
Rasmlaring buradami?
```

---

## 4️⃣ Agar Ishlamasa

### Log'da xatolik bor:
```
❌ Firebase Error: ...
```
→ Screenshot oling va yuboring

### Log'da "Uploading image" yo'q:
```
📝 Adding recipe...
💾 Saving recipe...
(📸 yoʻq)
```
→ Rasm tanlanmagan yoki yo'qolgan

### "permission-denied" xatolik:
```
❌ Firebase Error: permission-denied
```
→ Storage rules'ni tekshiring (1️⃣ qadam)

---

## 5️⃣ Qo'shimcha Debug

### Internet tekshirish:
```
Settings → Connectivity Test
```

### Camera/Gallery permission:
```
Settings → Apps → Retseptlar → Permissions
Camera ✅
Storage ✅
```

### Firebase project tekshirish:
```
Firebase Console → Project Overview
Project ID to'g'rimi?
```

---

## ✅ Kutilgan Natija:

**Muvaffaqiyatli:**
```
1. Rasm tanlandi ✅
2. Firebase'ga yuklandi ✅
3. URL saqland ✅
4. List'da rasm ko'rinadi ✅
5. Detail'da ham ko'rinadi ✅
```

**Agar biron xatolik bo'lsa:**
- Log'ni screenshot qiling
- Firebase Storage'ni screenshot qiling
- Yuboring! 📸

---

## 🎯 ENG MUHIM:

**Firebase Storage Rules to'g'ri sozlanishi SHART!**

Rules'siz rasm yuklanmaydi! ⚠️
