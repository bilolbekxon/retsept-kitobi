import 'package:cloud_firestore/cloud_firestore.dart';

/// Foydalanuvchi sozlamalari
/// Firestore: users/{userId}/settings
class UserSettings {
  final String userId;
  final String language; // "uz", "ru", "en"
  final bool notifications; // Bildirishnomalar
  final String theme; // "light", "dark", "system"

  UserSettings({
    required this.userId,
    required this.language,
    required this.notifications,
    required this.theme,
  });

  /// Firestore'dan o'qish
  factory UserSettings.fromFirestore(Map<String, dynamic> data, String id) {
    return UserSettings(
      userId: id,
      language: data['language'] ?? 'uz',
      notifications: data['notifications'] ?? true,
      theme: data['theme'] ?? 'system',
    );
  }

  /// Firestore'ga yozish
  Map<String, dynamic> toFirestore() {
    return {
      'language': language,
      'notifications': notifications,
      'theme': theme,
    };
  }

  /// Default sozlamalar
  factory UserSettings.defaultSettings(String userId) {
    return UserSettings(
      userId: userId,
      language: 'uz',
      notifications: true,
      theme: 'system',
    );
  }

  get fontSize => null;

  /// Copy with
  UserSettings copyWith({
    String? language,
    bool? notifications,
    String? theme,
  }) {
    return UserSettings(
      userId: userId,
      language: language ?? this.language,
      notifications: notifications ?? this.notifications,
      theme: theme ?? this.theme,
    );
  }
}
