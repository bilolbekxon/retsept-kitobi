import 'package:cloud_firestore/cloud_firestore.dart';

/// Foydalanuvchi reytingi
/// Firestore: ratings/{userId}
/// Global reyting - barcha foydalanuvchilar ko'radi
class UserRating {
  final String userId;
  final String username;
  final String avatarUrl;
  final int totalPoints; // Umumiy ballar
  final int weeklyPoints; // Shu haftalik ballar
  final int recipeCount; // Jami retseptlar soni
  final int weeklyRecipeCount; // Shu hafta qo'shgan retseptlar
  final int rank; // Reyting jadvalidagi o'rni
  final DateTime lastUpdated;

  UserRating({
    required this.userId,
    required this.username,
    required this.avatarUrl,
    required this.totalPoints,
    required this.weeklyPoints,
    required this.recipeCount,
    required this.weeklyRecipeCount,
    required this.rank,
    required this.lastUpdated,
  });

  /// Firestore'dan o'qish
  factory UserRating.fromFirestore(Map<String, dynamic> data, String id) {
    return UserRating(
      userId: id,
      username: data['username'] ?? '',
      avatarUrl: data['avatarUrl'] ?? 'assets/default_avatar.png',
      totalPoints: data['totalPoints'] ?? 0,
      weeklyPoints: data['weeklyPoints'] ?? 0,
      recipeCount: data['recipeCount'] ?? 0,
      weeklyRecipeCount: data['weeklyRecipeCount'] ?? 0,
      rank: data['rank'] ?? 0,
      lastUpdated: (data['lastUpdated'] as Timestamp).toDate(),
    );
  }

  /// Firestore'ga yozish
  Map<String, dynamic> toFirestore() {
    return {
      'username': username,
      'avatarUrl': avatarUrl,
      'totalPoints': totalPoints,
      'weeklyPoints': weeklyPoints,
      'recipeCount': recipeCount,
      'weeklyRecipeCount': weeklyRecipeCount,
      'rank': rank,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
    };
  }

  /// Yangi retsept qo'shilganda ball qo'shish
  UserRating addRecipePoints(int points) {
    return UserRating(
      userId: userId,
      username: username,
      avatarUrl: avatarUrl,
      totalPoints: totalPoints + points,
      weeklyPoints: weeklyPoints + points,
      recipeCount: recipeCount + 1,
      weeklyRecipeCount: weeklyRecipeCount + 1,
      rank: rank,
      lastUpdated: DateTime.now(),
    );
  }

  /// Haftalik balllarni reset qilish
  UserRating resetWeeklyPoints() {
    return UserRating(
      userId: userId,
      username: username,
      avatarUrl: avatarUrl,
      totalPoints: totalPoints,
      weeklyPoints: 0,
      recipeCount: recipeCount,
      weeklyRecipeCount: 0,
      rank: rank,
      lastUpdated: DateTime.now(),
    );
  }
}
