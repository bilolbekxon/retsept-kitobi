import 'package:cloud_firestore/cloud_firestore.dart';

/// Firebase'dan to'g'ridan-to'g'ri ball yangilash
class FirebasePointsUpdater {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Foydalanuvchi ballarini to'g'ridan-to'g'ri yangilash
  Future<void> updateUserPoints({
    required String userId,
    required int weeklyPoints,
    required int totalPoints,
    int? recipeCount,
    int? weeklyRecipeCount,
  }) async {
    try {
      final updates = <String, dynamic>{
        'weeklyPoints': weeklyPoints,
        'totalPoints': totalPoints,
        'lastUpdated': Timestamp.now(),
      };

      if (recipeCount != null) {
        updates['recipeCount'] = recipeCount;
      }

      if (weeklyRecipeCount != null) {
        updates['weeklyRecipeCount'] = weeklyRecipeCount;
      }

      await _firestore
          .collection('ratings')
          .doc(userId)
          .update(updates);

      print('✅ Ballar yangilandi!');
      print('Weekly: $weeklyPoints');
      print('Total: $totalPoints');
    } catch (e) {
      print('❌ Xatolik: $e');
      rethrow;
    }
  }

  /// Ball qo'shish (mavjud ballarga qo'shadi)
  Future<void> addPoints({
    required String userId,
    required int pointsToAdd,
  }) async {
    try {
      final doc = await _firestore
          .collection('ratings')
          .doc(userId)
          .get();

      if (!doc.exists) {
        throw Exception('Foydalanuvchi topilmadi');
      }

      final data = doc.data()!;
      final currentWeekly = data['weeklyPoints'] as int? ?? 0;
      final currentTotal = data['totalPoints'] as int? ?? 0;

      await updateUserPoints(
        userId: userId,
        weeklyPoints: currentWeekly + pointsToAdd,
        totalPoints: currentTotal + pointsToAdd,
      );

      print('✅ +$pointsToAdd ball qo\'shildi!');
    } catch (e) {
      print('❌ Xatolik: $e');
      rethrow;
    }
  }

  /// Ball kamaytirish
  Future<void> subtractPoints({
    required String userId,
    required int pointsToSubtract,
  }) async {
    try {
      final doc = await _firestore
          .collection('ratings')
          .doc(userId)
          .get();

      if (!doc.exists) {
        throw Exception('Foydalanuvchi topilmadi');
      }

      final data = doc.data()!;
      final currentWeekly = data['weeklyPoints'] as int? ?? 0;
      final currentTotal = data['totalPoints'] as int? ?? 0;

      await updateUserPoints(
        userId: userId,
        weeklyPoints: (currentWeekly - pointsToSubtract).clamp(0, double.infinity).toInt(),
        totalPoints: (currentTotal - pointsToSubtract).clamp(0, double.infinity).toInt(),
      );

      print('✅ -$pointsToSubtract ball kamaytirildi!');
    } catch (e) {
      print('❌ Xatolik: $e');
      rethrow;
    }
  }

  /// Balllarni 0 ga qaytarish (reset)
  Future<void> resetPoints({required String userId}) async {
    try {
      await updateUserPoints(
        userId: userId,
        weeklyPoints: 0,
        totalPoints: 0,
        recipeCount: 0,
        weeklyRecipeCount: 0,
      );

      print('✅ Ballar 0 ga qaytarildi!');
    } catch (e) {
      print('❌ Xatolik: $e');
      rethrow;
    }
  }

  /// Hozirgi ballarni ko'rish
  Future<Map<String, int>> getCurrentPoints({required String userId}) async {
    try {
      final doc = await _firestore
          .collection('ratings')
          .doc(userId)
          .get();

      if (!doc.exists) {
        return {
          'weeklyPoints': 0,
          'totalPoints': 0,
          'recipeCount': 0,
          'weeklyRecipeCount': 0,
        };
      }

      final data = doc.data()!;
      return {
        'weeklyPoints': data['weeklyPoints'] as int? ?? 0,
        'totalPoints': data['totalPoints'] as int? ?? 0,
        'recipeCount': data['recipeCount'] as int? ?? 0,
        'weeklyRecipeCount': data['weeklyRecipeCount'] as int? ?? 0,
      };
    } catch (e) {
      print('❌ Xatolik: $e');
      rethrow;
    }
  }
}

// ==================== QANDAY ISHLATISH ====================

// Misol 1: To'g'ridan-to'g'ri yangilash
void example1() async {
  final updater = FirebasePointsUpdater();
  
  await updater.updateUserPoints(
    userId: 'your_user_id_here',
    weeklyPoints: 10000,
    totalPoints: 50000,
    recipeCount: 100,
    weeklyRecipeCount: 50,
  );
}

// Misol 2: Ball qo'shish
void example2() async {
  final updater = FirebasePointsUpdater();
  
  await updater.addPoints(
    userId: 'your_user_id_here',
    pointsToAdd: 5000, // +5000 ball
  );
}

// Misol 3: Ball kamaytirish
void example3() async {
  final updater = FirebasePointsUpdater();
  
  await updater.subtractPoints(
    userId: 'your_user_id_here',
    pointsToSubtract: 1000, // -1000 ball
  );
}

// Misol 4: Hozirgi ballarni ko'rish
void example4() async {
  final updater = FirebasePointsUpdater();
  
  final points = await updater.getCurrentPoints(
    userId: 'your_user_id_here',
  );
  
  print('Weekly: ${points['weeklyPoints']}');
  print('Total: ${points['totalPoints']}');
}

// Misol 5: Reset (0 ga qaytarish)
void example5() async {
  final updater = FirebasePointsUpdater();
  
  await updater.resetPoints(
    userId: 'your_user_id_here',
  );
}
