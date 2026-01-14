# 🏆 Leaderboard System - Comprehensive Guide

## 📋 Umumiy Ma'lumot

Leaderboard tizimi foydalanuvchilarni reytinglash va raqobat o'tkazish uchun mo'ljallangan. Ikki xil leaderboard mavjud:
1. **Haftalik Leaderboard** - Bu hafta qo'shilgan retseptlar
2. **Barcha Vaqtlar Leaderboard** - Barchasi vaqt davomida

## 🎯 Features

### 1. 🥇 Podium Display
Top 3 foydalanuvchi maxsus podium ko'rinishida:
- **1-o'rin**: Oltin medal 🥇 (eng baland podium)
- **2-o'rin**: Kumush medal 🥈 (o'rta baland podium) 
- **3-o'rin**: Bronza medal 🥉 (eng past podium)

### 2. 📊 Statistics
- **Jami foydalanuvchilar** - Leaderboard'da nechta user
- **Jami retseptlar** - Qo'shilgan barcha retseptlar soni
- **Jami ballar** - Hamma foydalanuvchilar ballari yig'indisi
- **O'tgan hafta g'olibi** - Previous week winner (agar mavjud bo'lsa)

### 3. 🎨 User Cards
Har bir foydalanuvchi uchun maxsus card:
- Avatar (profil rasmi)
- Username
- Rank badge (#1, #2, #3, ...)
- Retseptlar soni
- Ball miqdori
- "Siz" belgisi (current user uchun)

### 4. 📱 Responsive Design
- Light mode va Dark mode support
- Gradient backgrounds
- Smooth animations
- Shadow effects

## 💻 Kod Struktura

```
lib/features/leaderboard/
├── models/
│   ├── user_rating.dart          # User rating model
│   └── weekly_history.dart       # Weekly history model
├── screens/
│   └── leaderboard_screen.dart   # Main leaderboard screen
└── widgets/
    ├── leaderboard_podium.dart   # Top 3 podium widget
    ├── leaderboard_stats.dart    # Statistics widget
    └── current_user_position.dart # User's position widget
```

## 🔧 Implementation

### 1. Podium Widget

```dart
LeaderboardPodium(
  firstUsername: 'User1',
  firstAvatar: 'https://...',
  firstPoints: 1500,
  secondUsername: 'User2',
  secondAvatar: 'https://...',
  secondPoints: 1200,
  thirdUsername: 'User3',
  thirdAvatar: 'https://...',
  thirdPoints: 1000,
  isDark: true,
)
```

**Features:**
- Animated height differences
- Color-coded medals
- Shadow effects
- Avatar with rank badge overlay

### 2. Statistics Widget

```dart
LeaderboardStats(
  totalUsers: 150,
  totalRecipes: 450,
  totalPoints: 125000,
  lastWeekWinner: 'Champion',
  lastWeekPoints: 2000,
  isDark: false,
)
```

**Features:**
- Icon-based stat cards
- Color-coded categories
- Last week winner highlight
- Responsive grid layout

### 3. User Card

```dart
_buildLeaderboardCard(
  rating: userRating,
  isCurrentUser: true,
  isDark: false,
  isAllTime: false,
)
```

**Features:**
- Gradient background for current user
- Rank badge with color
- Avatar display
- Points highlight
- Recipe count

## 📊 Database Schema

### Ratings Collection
```
/ratings/{userId}
{
  "username": "Bilolbek",
  "avatarUrl": "https://...",
  "weeklyPoints": 500,
  "totalPoints": 5000,
  "weeklyRecipeCount": 5,
  "recipeCount": 50,
  "rank": 1,
  "lastUpdated": Timestamp
}
```

### Weekly History Collection
```
/weeklyHistory/{weekId}/users/{userId}
{
  "username": "Bilolbek",
  "points": 500,
  "recipes": 5,
  "rank": 1,
  "weekStart": Timestamp,
  "weekEnd": Timestamp
}
```

## 🎨 UI Components

### Color Scheme

**Light Mode:**
- Background: `#f8f9fa`
- Card: `#ffffff`
- Primary: `#FF69B4`
- Secondary: `#FF1493`

**Dark Mode:**
- Background: `#0f0f1e`
- Card: `#1a1a2e`
- Primary: `#e94560`
- Secondary: `#ff6b9d`

### Rank Colors
```dart
Color _getRankColor(int rank) {
  switch (rank) {
    case 1: return Colors.amber.shade600;     // 🥇 Gold
    case 2: return Colors.grey.shade400;      // 🥈 Silver
    case 3: return Colors.brown.shade400;     // 🥉 Bronze
    default: return Colors.blue.shade400;     // Other
  }
}
```

### Rank Icons
```dart
IconData _getRankIcon(int rank) {
  switch (rank) {
    case 1: return Icons.emoji_events;         // Trophy
    case 2: return Icons.military_tech;        // Medal
    case 3: return Icons.workspace_premium;    // Badge
    default: return Icons.star_border;         // Star
  }
}
```

## 🔄 Data Flow

```
User Action → Points Service → Rating Service → Firestore
     ↓              ↓                 ↓             ↓
Add Recipe → +100 points → Update rating → Update DB
                                ↓
                        Leaderboard updates automatically
```

## 📱 Tabs Implementation

### Weekly Tab
```dart
TabBar(
  controller: _tabController,
  tabs: [
    Tab(text: 'Bu hafta'),    // This Week
    Tab(text: 'Barcha vaqt'), // All Time
  ],
)
```

### Tab Views
```dart
TabBarView(
  controller: _tabController,
  children: [
    _buildWeeklyTab(),    // Weekly leaderboard
    _buildAllTimeTab(),   // All-time leaderboard
  ],
)
```

## 🎯 Point System

### How Points Are Calculated

**Weekly Points:**
- Faqat shu haftada qo'shilgan retseptlar
- Har retsept: +100 ball
- Weekly reset: Har dushanba kuni

**Total Points:**
- Barcha vaqt davomida to'plangan ballar
- Milestone bonuses qo'shilgan
- Achievement rewards qo'shilgan

## 🔔 Notifications Integration

Leaderboard pozitsiyasi o'zgarganda notification:

```dart
await _achievementNotification.showLeaderboardAchievement(
  userId: userId,
  rank: 1,  // Top 1, 3, or 10
  language: 'uz',
);
```

**Notification Triggers:**
- Top 1 ga chiqqanda: 🥇 +1000 ball
- Top 3 ga kirganda: 🥈 +500 ball
- Top 10 ga kirganda: 🥉 +250 ball

## ✅ Features Checklist

- [x] Podium display for top 3
- [x] Statistics panel
- [x] User cards with rank badges
- [x] Weekly/All-time tabs
- [x] Dark/Light mode support
- [x] Current user highlighting
- [x] Smooth animations
- [x] Real-time updates
- [x] Avatar display
- [x] Points calculation
- [x] Recipe count tracking

## 🚀 Usage Example

```dart
// Navigate to leaderboard
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const LeaderboardScreen(),
  ),
);
```

## 🐛 Debug Tips

### Stream not updating?
```dart
// Check Firestore rules
allow read: if true; // For ratings collection

// Check stream subscription
StreamBuilder<List<UserRating>>(
  stream: _ratingService.getTopRatings(limit: 50),
  builder: (context, snapshot) {
    print('Stream state: ${snapshot.connectionState}');
    print('Has data: ${snapshot.hasData}');
    print('Data length: ${snapshot.data?.length}');
    // ...
  },
)
```

### Podium not showing?
```dart
// Check if ratings list has data
if (ratings.isEmpty) {
  print('❌ No ratings data');
  return;
}

print('✅ Ratings count: ${ratings.length}');
print('Top 3: ${ratings.take(3).map((r) => r.username).toList()}');
```

### Points not accurate?
```dart
// Verify points calculation
final user = await FirebaseFirestore.instance
    .collection('users')
    .doc(userId)
    .get();

final points = user.data()?['points'] ?? 0;
print('User points in DB: $points');

final rating = await FirebaseFirestore.instance
    .collection('ratings')
    .doc(userId)
    .get();

final ratingPoints = rating.data()?['totalPoints'] ?? 0;
print('Rating points: $ratingPoints');
```

## 📈 Performance Optimization

### Pagination
```dart
// Load more users on scroll
stream: _ratingService.getTopRatings(
  limit: 50,  // Start with 50
  startAfter: lastDocument, // For pagination
)
```

### Caching
```dart
// Cache top 10 users
final topUsers = await _ratingService
    .getTopRatings(limit: 10)
    .first;

// Store in local storage
await SharedPreferences.getInstance()
    .then((prefs) => prefs.setString(
      'top_users', 
      jsonEncode(topUsers),
    ));
```

## 🎨 Customization

### Change Podium Colors
```dart
// leaderboard_podium.dart
final color = rank == 1 
    ? Colors.purple       // Your custom color
    : rank == 2 
        ? Colors.cyan
        : Colors.pink;
```

### Adjust Podium Heights
```dart
height: rank == 1 
    ? 200  // Taller for 1st place
    : rank == 2 
        ? 150
        : 120;
```

### Custom Stats
```dart
LeaderboardStats(
  // Add your custom stats
  customStat1: value1,
  customStat2: value2,
  // ...
)
```

## 🌍 Localization

Add translations in `app_localizations.dart`:

```dart
class AppLocalizations {
  // Leaderboard
  String get leaderboard => 'Leaderboard';
  String get thisWeek => 'Bu hafta';
  String get allTime => 'Barcha vaqt';
  String get yourRank => 'Sizning o\'rningiz';
  String get lastWeekWinner => 'O\'tgan hafta g\'olibi';
  // ...
}
```

## 📞 Support

Muammo yuzaga kelsa:
1. Log'larni tekshiring
2. Firestore rules'ni tekshiring
3. Stream connection'ni verify qiling
4. Points calculation'ni debug qiling

---

**Created:** 2025-01-05
**Version:** 2.0
**Status:** ✅ Ready with Podium & Stats
