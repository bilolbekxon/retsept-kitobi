/// Avatar variantlari
class AvatarOption {
  final String id;
  final String assetPath; // "assets/avatars/avatar1.svg"
  final String name;
  final bool isPremium; // Bepul yoki to'lovli

  AvatarOption({
    required this.id,
    required this.assetPath,
    required this.name,
    required this.isPremium,
  });

  String get imagePath => assetPath;

  static List<AvatarOption> availableAvatars = AvatarsList.getDefaultAvatars();
}

/// Avatar ro'yxati  
class AvatarsList {
  static List<AvatarOption> getDefaultAvatars() {
    return [
      AvatarOption(
        id: '1',
        assetPath: 'assets/avatars/avatar1.png',
        name: 'Qizil sochli ayol',
        isPremium: false,
      ),
      AvatarOption(
        id: '2',
        assetPath: 'assets/avatars/avatar2.png',
        name: 'Ko\'zoynak qiz',
        isPremium: false,
      ),
      AvatarOption(
        id: '3',
        assetPath: 'assets/avatars/avatar3.png',
        name: 'Binafsha ayol',
        isPremium: false,
      ),
      AvatarOption(
        id: '4',
        assetPath: 'assets/avatars/avatar4.png',
        name: 'Qizil lab ayol',
        isPremium: false,
      ),
      AvatarOption(
        id: '5',
        assetPath: 'assets/avatars/avatar5.png',
        name: 'Binafsha erkak',
        isPremium: false,
      ),
      AvatarOption(
        id: '6',
        assetPath: 'assets/avatars/avatar6.png',
        name: 'Soqolli erkak',
        isPremium: false,
      ),
      AvatarOption(
        id: '7',
        assetPath: 'assets/avatars/avatar7.png',
        name: 'Binafsha qiz',
        isPremium: false,
      ),
      AvatarOption(
        id: '8',
        assetPath: 'assets/avatars/avatar8.png',
        name: 'Ko\'k soqol',
        isPremium: false,
      ),
    ];
  }

  /// Bepul avatarlar
  static List<AvatarOption> getFreeAvatars() {
    return getDefaultAvatars().where((avatar) => !avatar.isPremium).toList();
  }

  /// Premium avatarlar
  static List<AvatarOption> getPremiumAvatars() {
    return getDefaultAvatars().where((avatar) => avatar.isPremium).toList();
  }
}
