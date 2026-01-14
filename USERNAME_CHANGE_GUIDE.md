# 👤 USERNAME O'ZGARTIRISH - QO'LLANMA

## ✅ Tayyor! Username o'zgartirish funksiyasi ishlaydi!

### 📱 Qanday ishlatish:

#### 1️⃣ **Settings Ekraniga O'tish**
```
Pastdagi navigation → Settings tab
```

#### 2️⃣ **Username O'zgartirish**
```
1. Yuqoridagi ProfileHeader'da "Edit" tugmasini bosing (qalam icon)
2. Dialog ochildi
3. Yangi username kiriting
4. "Save" tugmasini bosing
5. ✅ "Username o'zgartirildi" xabari chiqadi
```

#### 3️⃣ **Natija**
```
Username avtomatik yangilanadi:
✅ Settings ekranida
✅ Leaderboard'da
✅ Public profile'da (boshqalar ko'radi)
```

---

## 🔄 Qayerda Yangilanadi?

### Avatar va Username O'zgarganda:

1. **users/{userId}** ← Private profil
   - username
   - avatarUrl
   - email (private)

2. **ratings/{userId}** ← Leaderboard
   - username
   - avatarUrl
   - weeklyPoints
   - totalPoints

3. **publicProfiles/{userId}** ← Public (YANGI!)
   - username (barchaga ko'rinadi)
   - avatarUrl (barchaga ko'rinadi)

---

## 🎨 Dialog Xususiyatlari

### Yangilangan Dialog:
- ✨ Gradient icon container
- 📝 Autofocus input
- 💡 Info message: "Bu username leaderboard'da barchaga ko'rinadi"
- 🎨 Gradient save button
- 🌓 Dark/Light mode support

---

## 📝 Test Qilish

### 1. Username O'zgartirish:
```
1. Settings → Edit username
2. Yangi nom kiriting: "SuperUser123"
3. Save bosing
4. ✅ Muvaffaqiyatli xabar
5. ProfileHeader'da yangi nom ko'rinadi
```

### 2. Leaderboard'da Ko'rish:
```
1. Leaderboard tabiga o'ting
2. ✅ Yangi username ko'rinadi
3. Real-time yangilanadi
```

### 3. Boshqa Foydalanuvchilar:
```
1. Ikkinchi qurilmada kirish
2. Leaderboard'ga o'tish
3. ✅ Birinchi foydalanuvchining yangi username'i ko'rinadi
```

---

## 🔐 Privacy

### ❌ PRIVATE (faqat o'zi ko'radi):
- Email
- Settings
- Password

### ✅ PUBLIC (hamma ko'radi):
- **Username** ← Yangi!
- **Avatar** ← Yangi!
- Ratings (ballar, rank)

---

## 🐛 Troubleshooting

### Username o'zgarmayapti?
```
✅ Internet bormi?
✅ Firebase Security Rules to'g'rimi?
✅ Console loglarni tekshiring
```

### Boshqa foydalanuvchilarda ko'rinmayapti?
```
✅ Public Profile Service ishlayaptimi?
✅ publicProfiles collection bormi?
✅ Security Rules publish qilindimi?
```

---

## 🎯 Keyingi Qadamlar

1. ✅ Firebase Security Rules'ni publish qiling
2. ✅ `flutter run` bajaring
3. ✅ Username o'zgartiring
4. ✅ Leaderboard'da ko'ring

---

## 💡 Maslahatlar

- **Username noyob bo'lishi shart emas** - bir xil bo'lishi mumkin
- **Emoji ishlatish mumkin** - 🎮 GameMaster ✨
- **Uzunlik**: 3-20 ta belgi (tavsiya)
- **Tez-tez o'zgartirish mumkin** - cheklov yo'q

---

**Versiya**: 1.1.0  
**Sana**: 2025-01-03  
**Status**: ✅ Ishlayapti

---

## 📸 Screenshot

Keyingi test qilganda screenshot yuboring:
1. Username o'zgartirish dialogi
2. Muvaffaqiyatli xabar
3. Leaderboard'da yangi username

Happy Testing! 🚀
