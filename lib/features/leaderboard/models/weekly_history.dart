import 'package:cloud_firestore/cloud_firestore.dart';

/// Haftalik tarix
/// Firestore: weeklyHistory/{weekId}/users/{userId}
class WeeklyHistory {
  final String weekId; // Format: "2026-W01"
  final String userId;
  final int pointsEarned; // Shu haftada olingan ballar
  final int recipesAdded; // Shu haftada qo'shgan retseptlar
  final int finalRank; // Hafta oxiridagi o'rni
  final DateTime weekStart;
  final DateTime weekEnd;

  WeeklyHistory({
    required this.weekId,
    required this.userId,
    required this.pointsEarned,
    required this.recipesAdded,
    required this.finalRank,
    required this.weekStart,
    required this.weekEnd,
  });

  /// Firestore'dan o'qish
  factory WeeklyHistory.fromFirestore(Map<String, dynamic> data) {
    return WeeklyHistory(
      weekId: data['weekId'] ?? '',
      userId: data['userId'] ?? '',
      pointsEarned: data['pointsEarned'] ?? 0,
      recipesAdded: data['recipesAdded'] ?? 0,
      finalRank: data['finalRank'] ?? 0,
      weekStart: (data['weekStart'] as Timestamp).toDate(),
      weekEnd: (data['weekEnd'] as Timestamp).toDate(),
    );
  }

  /// Firestore'ga yozish
  Map<String, dynamic> toFirestore() {
    return {
      'weekId': weekId,
      'userId': userId,
      'pointsEarned': pointsEarned,
      'recipesAdded': recipesAdded,
      'finalRank': finalRank,
      'weekStart': Timestamp.fromDate(weekStart),
      'weekEnd': Timestamp.fromDate(weekEnd),
    };
  }

  /// Hafta ID yaratish
  static String generateWeekId(DateTime date) {
    final year = date.year;
    final weekNumber = _getWeekNumber(date);
    return '$year-W${weekNumber.toString().padLeft(2, '0')}';
  }

  /// Hafta raqamini olish
  static int _getWeekNumber(DateTime date) {
    final firstDayOfYear = DateTime(date.year, 1, 1);
    final daysSinceFirstDay = date.difference(firstDayOfYear).inDays;
    return ((daysSinceFirstDay + firstDayOfYear.weekday) / 7).ceil();
  }

  /// Hozirgi hafta boshlanish va tugash sanalarini olish
  static Map<String, DateTime> getCurrentWeekDates() {
    final now = DateTime.now();
    final weekday = now.weekday;
    final monday = now.subtract(Duration(days: weekday - 1));
    final sunday = monday.add(const Duration(days: 6));

    return {
      'start': DateTime(monday.year, monday.month, monday.day),
      'end': DateTime(sunday.year, sunday.month, sunday.day, 23, 59, 59),
    };
  }
}
