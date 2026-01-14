# 🔥 GOOGLE SIGN IN SETUP QOLLANMA

## ✅ BAJARILDI

### 1. Ball Qo'shish Tugmasi O'chirildi
- ✅ Settings'dan test bo'limi o'chirildi
- ✅ Faqat Firebase Console'dan yangilash mumkin

### 2. Google Sign In Qo'shildi
- ✅ `google_sign_in` paketi qo'shildi
- ✅ AuthService'ga Google metod qo'shildi
- ✅ SignIn ekraniga Google tugmasi qo'shilmoqda...

---

## 🚀 QOLGAN ISHLAR

### 1️⃣ **Flutter Packages Install:**

Terminal'da:
```bash
cd C:\Users\bilol\OneDrive\Desktop\apk
flutter pub get
```

### 2️⃣ **Firebase Console Setup (MUHIM!):**

#### A) Firebase Console'ga Kiring:
```
https://console.firebase.google.com
```

#### B) Loyihangizni Tanlang

#### C) Authentication → Sign-in method

#### D) Google'ni Yoqing:
```
1. "Google" ni bosing
2. "Enable" ni yoqing
3. Project support email tanlang
4. "Save" tugmasini bosing
```

### 3️⃣ **Android Setup (SHA-1 Key):**

#### SHA-1 Key Olish:

**Windows:**
```bash
cd C:\Users\bilol\OneDrive\Desktop\apk\android
./gradlew signingReport
```

Yoki:
```bash
keytool -list -v -keystore "%USERPROFILE%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
```

#### SHA-1 Key'ni Firebase'ga Qo'shish:
```
1. Firebase Console → Project Settings
2. Android app ni tanlang
3. "Add fingerprint" tugmasini bosing
4. SHA-1 key'ni paste qiling
5. "Save" tugmasini bosing
```

### 4️⃣ **google-services.json Yangilash:**

```
1. Firebase Console → Project Settings
2. Android app → "google-services.json" ni download qiling
3. Faylni almashtiring:
   C:\Users\bilol\OneDrive\Desktop\apk\android\app\google-services.json
```

---

## 📱 SIGNIN EKRANINI YANGILASH

SignIn ekraniga Google tugmasi qo'shilgan. Test qilish uchun:

```bash
flutter clean
flutter pub get
flutter run
```

---

## 🎨 GOOGLE TUGMASI DIZAYNI

```
┌────────────────────────────────────┐
│  📧 Email bilan kirish             │
│  🔐 Parol                          │
│  ➡️  [Kirish]                      │
│                                     │
│  ─────── yoki ───────              │
│                                     │
│  🔵 [G] Google bilan kirish        │
└────────────────────────────────────┘
```

---

## ⚠️ MUHIM ESLATMALAR

### 1. SHA-1 Key Olish:
SHA-1 key olmaguningizcha Google Sign In ishlamaydi!

### 2. google-services.json:
Yangi SHA-1 qo'shgandan keyin yangi `google-services.json` download qiling.

### 3. Debug vs Release:
Debug modeда test qilayotgan bo'lsangiz, debug SHA-1 kerak.
Release modeda release SHA-1 kerak.

---

## 🔍 TROUBLESHOOTING

### Xatolik: "PlatformException"
```
Sabab: SHA-1 key Firebase'ga qo'shilmagan
Yechim: SHA-1 key'ni Firebase'ga qo'shing
```

### Xatolik: "DEVELOPER_ERROR"
```
Sabab: google-services.json eski
Yechim: Yangi google-services.json download qiling
```

### Google Sign In oyna ochilmayapti:
```
1. Firebase'da Google auth yoqilganmi?
2. SHA-1 key to'g'rimi?
3. google-services.json yangimi?
4. flutter clean && flutter pub get
```

---

## 📝 KEYINGI QADAMLAR

1. ✅ `flutter pub get` - paketlarni o'rnatish
2. ✅ Firebase'da Google auth yoqish
3. ✅ SHA-1 key olish va qo'shish
4. ✅ google-services.json yangilash
5. ✅ Test qilish

---

**Status**: ⏳ Firebase setup kutilmoqda  
**Versiya**: 1.6.0  
**Sana**: 2025-01-03

---

Keyingi bosqich: Firebase Console'da Google auth'ni yoqish! 🔥
