/// Ilova konstantalari
class AppConstants {
  // Reyting tizimi
  static const int pointsPerRecipe = 100;
  static const int weekResetDay = 1; // Dushanba (1=Dushanba, 7=Yakshanba)

  // Default qiymatlar
  static const String defaultAvatarPath = 'assets/default_avatar.svg';
  static const String appVersion = '1.0.0';

  // Firestore collections
  static const String usersCollection = 'users';
  static const String recipesCollection = 'recipes';
  static const String ratingsCollection = 'ratings';
  static const String weeklyHistoryCollection = 'weeklyHistory';
  static const String settingsDocument = 'settings';
  static const String profileDocument = 'profile';
  static const String appInfoDocument = 'appInfo';

  // Retsept kategoriyalari
  static const List<String> recipeCategories = [
    'Barcha',
    'Birinchi taomlar',
    'Ikkinchi taomlar',
    'Salatlar',
    'Shirinliklar',
    'Ichimliklar',
    'Nonushta',
    'Milliy taomlar',
  ];

  // Tillar
  static const List<Map<String, String>> languages = [
    {'code': 'uz', 'name': 'O\'zbekcha'},
    {'code': 'ru', 'name': 'Русский'},
    {'code': 'en', 'name': 'English'},
  ];

  // Theme options
  static const List<Map<String, String>> themes = [
    {'code': 'light', 'name': 'Yorug\''},
    {'code': 'dark', 'name': 'Qorong\'i'},
    {'code': 'system', 'name': 'Sistema'},
  ];

  // Font sizes
  static const List<Map<String, dynamic>> fontSizes = [
    {'size': 14.0, 'name': 'Kichik'},
    {'size': 16.0, 'name': 'O\'rtacha'},
    {'size': 18.0, 'name': 'Katta'},
  ];

  // Ilova haqida
  static const String developerName = 'Bilol';
  static const String appDescription =
      'Retseptlar Kitobi - Bu ilova retseptlarni baham ko\'rish va boshqalar bilan musobaqalashish uchun mo\'ljallangan. Har bir qo\'shilgan retsept uchun 100 ball beriladi va har hafta reyting yangilanadi.';
  static const String contactEmail = 'support@retseptlar.uz';
  static const String privacyPolicyUrl = 'https://retseptlar.uz/privacy';
  static const String termsOfServiceUrl = 'https://retseptlar.uz/terms';

  // Xususiyatlar ro'yxati
  static const List<String> appFeatures = [
    '✅ Retseptlar qo\'shish va boshqarish',
    '✅ Haftalik reyting tizimi',
    '✅ Har retsept uchun 100 ball',
    '✅ Avatar tanlash',
    '✅ Sozlamalar (til, tema, font)',
    '✅ Real-time yangilanishlar',
    '✅ Firebase orqali bulutda saqlash',
  ];
}
