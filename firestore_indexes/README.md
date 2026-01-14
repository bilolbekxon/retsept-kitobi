# Firestore Indexlar

## Kerakli indexlar

Leaderboard va reyting tizimi to'g'ri ishlashi uchun Firebase Console'da quyidagi composite indexlarni yaratish kerak:

### 1. Haftalik Reyting Index
- **Collection**: `ratings`
- **Fields**:
  - `weeklyPoints` (Descending)
  - `lastUpdated` (Descending)

### 2. Barcha Vaqt Reyting Index
- **Collection**: `ratings`
- **Fields**:
  - `totalPoints` (Descending)
  - `lastUpdated` (Descending)

### 3. Haftalik Tarix Index (agar kerak bo'lsa)
- **Collection Group**: `users` (collection group query)
- **Fields**:
  - `userId` (Ascending)
  - `weekStart` (Descending)

## Qanday yaratish:

1. Firebase Console'ga kiring: https://console.firebase.google.com
2. Loyihangizni tanlang
3. **Firestore Database** ga o'ting
4. **Indexes** tabni tanlang
5. **Add Index** tugmasini bosing
6. Yuqoridagi ma'lumotlarni kiriting va **Create** ni bosing

## Yoki avtomatik yaratish:

Ilovani ishga tushiring va leaderboard ekraniga o'ting. Agar index yo'q bo'lsa, Firebase xatolik beradi va consoleda index yaratish uchun link chiqadi. Shu linkni bosing va Firebase avtomatik index yaratadi.

## Hozirgi holatda:

✅ **1000 ball** - Har bir retsept qo'shganda beriladi
✅ **Real-time** - StreamBuilder orqali avtomatik yangilanadi
✅ **Haftalik reyting** - `weeklyPoints` bo'yicha
✅ **Barcha vaqt reyting** - `totalPoints` bo'yicha
✅ **Rank tizimi** - Avtomatik hisoblanadi
✅ **Ball qo'shish/olib tashlash** - Retsept qo'shish/o'chirish bilan

## Test qilish:

1. Ilovaga kirish
2. Yangi retsept qo'shish
3. Leaderboard ekranida o'z reytingingizni ko'rish
4. 1000 ball qo'shilganini tekshirish
5. Real-time yangilanishni kuzatish
