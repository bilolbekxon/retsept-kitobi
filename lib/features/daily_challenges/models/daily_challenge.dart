import 'package:cloud_firestore/cloud_firestore.dart';

/// Daily Challenge Model
/// Kunlik vazifalar uchun model
class DailyChallenge {
  final String id;
  final String titleUz;
  final String titleRu;
  final String titleEn;
  final String descriptionUz;
  final String descriptionRu;
  final String descriptionEn;
  final String type; // 'add_recipe', 'add_image', 'get_rating', 'streak', 'share'
  final int targetValue; // Target miqdori (e.g., 3 retsept qo'shish)
  final int rewardPoints; // Mukofot ballari
  final String emoji; // Challenge emoji
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;

  DailyChallenge({
    required this.id,
    required this.titleUz,
    required this.titleRu,
    required this.titleEn,
    required this.descriptionUz,
    required this.descriptionRu,
    required this.descriptionEn,
    required this.type,
    required this.targetValue,
    required this.rewardPoints,
    required this.emoji,
    required this.startDate,
    required this.endDate,
    required this.isActive,
  });

  /// Get localized title
  String getTitle(String language) {
    switch (language) {
      case 'uz':
        return titleUz;
      case 'ru':
        return titleRu;
      case 'en':
        return titleEn;
      default:
        return titleUz;
    }
  }

  /// Get localized description
  String getDescription(String language) {
    switch (language) {
      case 'uz':
        return descriptionUz;
      case 'ru':
        return descriptionRu;
      case 'en':
        return descriptionEn;
      default:
        return descriptionUz;
    }
  }

  /// From Firestore
  factory DailyChallenge.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DailyChallenge(
      id: doc.id,
      titleUz: data['titleUz'] ?? '',
      titleRu: data['titleRu'] ?? '',
      titleEn: data['titleEn'] ?? '',
      descriptionUz: data['descriptionUz'] ?? '',
      descriptionRu: data['descriptionRu'] ?? '',
      descriptionEn: data['descriptionEn'] ?? '',
      type: data['type'] ?? 'add_recipe',
      targetValue: data['targetValue'] ?? 1,
      rewardPoints: data['rewardPoints'] ?? 100,
      emoji: data['emoji'] ?? '🎯',
      startDate: (data['startDate'] as Timestamp).toDate(),
      endDate: (data['endDate'] as Timestamp).toDate(),
      isActive: data['isActive'] ?? true,
    );
  }

  /// To Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'titleUz': titleUz,
      'titleRu': titleRu,
      'titleEn': titleEn,
      'descriptionUz': descriptionUz,
      'descriptionRu': descriptionRu,
      'descriptionEn': descriptionEn,
      'type': type,
      'targetValue': targetValue,
      'rewardPoints': rewardPoints,
      'emoji': emoji,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'isActive': isActive,
    };
  }

  /// Copy with
  DailyChallenge copyWith({
    String? id,
    String? titleUz,
    String? titleRu,
    String? titleEn,
    String? descriptionUz,
    String? descriptionRu,
    String? descriptionEn,
    String? type,
    int? targetValue,
    int? rewardPoints,
    String? emoji,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
  }) {
    return DailyChallenge(
      id: id ?? this.id,
      titleUz: titleUz ?? this.titleUz,
      titleRu: titleRu ?? this.titleRu,
      titleEn: titleEn ?? this.titleEn,
      descriptionUz: descriptionUz ?? this.descriptionUz,
      descriptionRu: descriptionRu ?? this.descriptionRu,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      type: type ?? this.type,
      targetValue: targetValue ?? this.targetValue,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      emoji: emoji ?? this.emoji,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
    );
  }
}

/// User Challenge Progress Model
/// Foydalanuvchining vazifa jarayoni
class UserChallengeProgress {
  final String challengeId;
  final String userId;
  final int currentValue; // Hozirgi qiymat
  final int targetValue; // Target qiymat
  final bool isCompleted; // Bajarilganmi
  final DateTime? completedAt; // Bajarilgan vaqt
  final bool rewardClaimed; // Mukofot olinganmi

  UserChallengeProgress({
    required this.challengeId,
    required this.userId,
    required this.currentValue,
    required this.targetValue,
    required this.isCompleted,
    this.completedAt,
    required this.rewardClaimed,
  });

  /// Progress percentage
  double get progressPercentage {
    if (targetValue == 0) return 0.0;
    return (currentValue / targetValue).clamp(0.0, 1.0);
  }

  /// Is reward available to claim
  bool get canClaimReward {
    return isCompleted && !rewardClaimed;
  }

  /// From Firestore
  factory UserChallengeProgress.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserChallengeProgress(
      challengeId: data['challengeId'] ?? '',
      userId: data['userId'] ?? '',
      currentValue: data['currentValue'] ?? 0,
      targetValue: data['targetValue'] ?? 1,
      isCompleted: data['isCompleted'] ?? false,
      completedAt: data['completedAt'] != null
          ? (data['completedAt'] as Timestamp).toDate()
          : null,
      rewardClaimed: data['rewardClaimed'] ?? false,
    );
  }

  /// To Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'challengeId': challengeId,
      'userId': userId,
      'currentValue': currentValue,
      'targetValue': targetValue,
      'isCompleted': isCompleted,
      'completedAt': completedAt != null 
          ? Timestamp.fromDate(completedAt!) 
          : null,
      'rewardClaimed': rewardClaimed,
      'lastUpdated': FieldValue.serverTimestamp(),
    };
  }

  /// Copy with
  UserChallengeProgress copyWith({
    String? challengeId,
    String? userId,
    int? currentValue,
    int? targetValue,
    bool? isCompleted,
    DateTime? completedAt,
    bool? rewardClaimed,
  }) {
    return UserChallengeProgress(
      challengeId: challengeId ?? this.challengeId,
      userId: userId ?? this.userId,
      currentValue: currentValue ?? this.currentValue,
      targetValue: targetValue ?? this.targetValue,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      rewardClaimed: rewardClaimed ?? this.rewardClaimed,
    );
  }
}
