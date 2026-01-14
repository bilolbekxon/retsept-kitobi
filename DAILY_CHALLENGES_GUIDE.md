# 📅 Daily Challenges System - Complete Guide

## 📋 Umumiy Ma'lumot

Daily Challenges - foydalanuvchilarga har kuni yangi vazifalar berib, ularni faol ishtirok etishga undovchi tizim.

## 🎯 Challenge Turlari

### 1. 📝 Add Recipe Challenges
- **3 ta retsept qo'shing** - +300 ball
- Har kuni refresh bo'ladi
- Retsept qo'shganda avtomatik tekshiriladi

### 2. 📸 Upload Image Challenges
- **5 ta rasm yuklang** - +200 ball
- Retseptga rasm qo'shganda count qilinadi

### 3. ❤️ Get Rating Challenges
- **10 ta like oling** - +500 ball
- Retseptingizga like kelganda count qilinadi

### 4. 🔥 Login Streak Challenges
- **7 kun ketma-ket kiring** - +1000 ball
- Uzil-kesil kirish kerak
- Bir kun qoldirsa, restart

### 5. 🔗 Share Challenges
- **3 ta retsept ulashing** - +400 ball
- Social media'da ulashganda count qilinadi

## 💻 Implementation

### Models
```dart
// DailyChallenge model
class DailyChallenge {
  final String id;
  final String titleUz;
  final int targetValue;
  final int rewardPoints;
  final String emoji;
  // ...
}

// UserChallengeProgress model
class UserChallengeProgress {
  final String challengeId;
  final int currentValue;
  final bool isCompleted;
  final bool rewardClaimed;
  // ...
}
```

### Service Usage
```dart
final challengeService = DailyChallengeService();

// Get today's challenges
Stream<List<DailyChallenge>> challenges = 
    challengeService.getTodaysChallenges();

// Get user progress
Stream<List<UserChallengeProgress>> progress = 
    challengeService.getUserChallengeProgress(userId);

// Update progress
await challengeService.checkRecipeChallenges(userId);

// Claim reward
await challengeService.claimChallengeReward(
  userId: userId,
  challengeId: challengeId,
  language: 'uz',
);
```

## 🗄️ Database Schema

### Daily Challenges Collection
```
/dailyChallenges/{challengeId}
{
  "titleUz": "3 ta retsept qo'shing",
  "titleRu": "Добавьте 3 рецепта",
  "titleEn": "Add 3 Recipes",
  "type": "add_recipe",
  "targetValue": 3,
  "rewardPoints": 300,
  "emoji": "📝",
  "startDate": Timestamp,
  "endDate": Timestamp,
  "isActive": true
}
```

### User Challenge Progress
```
/users/{userId}/challengeProgress/{challengeId}
{
  "challengeId": "add_3_recipes",
  "userId": "user123",
  "currentValue": 2,
  "targetValue": 3,
  "isCompleted": false,
  "completedAt": null,
  "rewardClaimed": false,
  "lastUpdated": Timestamp
}
```

## 🔄 Auto-Update Flow

### When user adds recipe:
```dart
// firestore_service.dart
await addRecipe(userId, recipe) async {
  // ... save recipe ...
  
  // Check challenges
  await DailyChallengeService().checkRecipeChallenges(userId);
}
```

### When user uploads image:
```dart
await uploadImage(userId, image) async {
  // ... save image ...
  
  await DailyChallengeService().checkImageChallenges(userId);
}
```

## 🔔 Notifications

Challenge completed bo'lganda avtomatik notification yuboriladi:
```dart
🎉 Yangi yutuq ochildi!
📝 3 ta retsept qo'shing - +300 ball
```

## ⏰ Daily Reset

Challenges har kuni avtomatik reset bo'ladi:
- Midnight (00:00) da yangi challenges
- Previous day progress saqlanadi history'da

## 🎨 UI Components

### Challenge Card
- Progress bar
- Current/Target value
- Reward points
- Claim button (if completed)
- Emoji icon

### Challenge Screen
- All active challenges
- User progress for each
- Claim rewards section
- Completed challenges history

## 📊 Statistics

Track user engagement:
- Total challenges completed
- Total rewards claimed
- Current streak
- Best day performance

## ✅ Integration Checklist

- [x] DailyChallenge model
- [x] UserChallengeProgress model
- [x] DailyChallengeService
- [x] Auto-update on user actions
- [x] Notification system
- [x] Reward claiming
- [ ] Challenge UI screen (bonus)
- [ ] Progress widgets (bonus)

## 🚀 Next Steps

Bu tizim to'liq ishlaydi va `firestore_service.dart` ga integratsiya qilingan. Challenge screen yaratish ixtiyoriy - asosiy funksiya backend'da ishlayapti.

---

**Created:** 2025-01-05
**Version:** 1.0
**Status:** ✅ Backend Ready
