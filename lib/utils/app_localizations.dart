import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Global lokalizatsiya klassi
/// Barcha ekranlar uchun tarjimalar
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('uz', ''),
    Locale('ru', ''),
    Locale('en', ''),
  ];

  // Umumiy matnlar
  String get cancel => _localizedStrings['cancel']!;
  String get save => _localizedStrings['save']!;
  String get edit => _localizedStrings['edit']!;
  String get delete => _localizedStrings['delete']!;
  String get update => _localizedStrings['update']!;
  String get tapToChangeImage => _localizedStrings['tapToChangeImage']!;
  String get yes => _localizedStrings['yes']!;
  String get no => _localizedStrings['no']!;
  String get error => _localizedStrings['error']!;
  String get success => _localizedStrings['success']!;
  String get loading => _localizedStrings['loading']!;
  String get search => _localizedStrings['search']!;
  
  // Settings ekrani
  String get settings => _localizedStrings['settings']!;
  String get profileSettings => _localizedStrings['profileSettings']!;
  String get appSettings => _localizedStrings['appSettings']!;
  String get language => _localizedStrings['language']!;
  String get theme => _localizedStrings['theme']!;
  String get notifications => _localizedStrings['notifications']!;
  String get notificationsDesc => _localizedStrings['notificationsDesc']!;
  String get account => _localizedStrings['account']!;
  String get logout => _localizedStrings['logout']!;
  String get logoutDesc => _localizedStrings['logoutDesc']!;
  String get logoutConfirm => _localizedStrings['logoutConfirm']!;
  String get yesLogout => _localizedStrings['yesLogout']!;
  
  // Username tahrirlash
  String get editUsername => _localizedStrings['editUsername']!;
  String get newUsername => _localizedStrings['newUsername']!;
  String get usernameChanged => _localizedStrings['usernameChanged']!;
  String get usernameEmpty => _localizedStrings['usernameEmpty']!;
  
  // Avatar
  String get selectAvatar => _localizedStrings['selectAvatar']!;
  String get avatarChanged => _localizedStrings['avatarChanged']!;
  
  // Tema va Til
  String get languageChanged => _localizedStrings['languageChanged']!;
  String get themeChanged => _localizedStrings['themeChanged']!;
  String get notificationsEnabled => _localizedStrings['notificationsEnabled']!;
  String get notificationsDisabled => _localizedStrings['notificationsDisabled']!;
  
  // Tema nomlari
  String get lightTheme => _localizedStrings['lightTheme']!;
  String get darkTheme => _localizedStrings['darkTheme']!;
  String get systemTheme => _localizedStrings['systemTheme']!;
  
  // Retseptlar
  String get recipes => _localizedStrings['recipes']!;
  String get addRecipe => _localizedStrings['addRecipe']!;
  String get editRecipe => _localizedStrings['editRecipe']!;
  String get deleteRecipe => _localizedStrings['deleteRecipe']!;
  String get deleteRecipeConfirm => _localizedStrings['deleteRecipeConfirm']!;
  String get recipeName => _localizedStrings['recipeName']!;
  String get recipeNameHint => _localizedStrings['recipeNameHint']!;
  String get ingredients => _localizedStrings['ingredients']!;
  String get ingredientsHint => _localizedStrings['ingredientsHint']!;
  String get instructions => _localizedStrings['instructions']!;
  String get instructionsHint => _localizedStrings['instructionsHint']!;
  String get category => _localizedStrings['category']!;
  String get selectCategory => _localizedStrings['selectCategory']!;
  String get recipeAdded => _localizedStrings['recipeAdded']!;
  String get recipeUpdated => _localizedStrings['recipeUpdated']!;
  String get recipeDeleted => _localizedStrings['recipeDeleted']!;
  String get myRecipes => _localizedStrings['myRecipes']!;
  String get noRecipes => _localizedStrings['noRecipes']!;
  
  // Leaderboard
  String get leaderboard => _localizedStrings['leaderboard']!;
  String get thisWeek => _localizedStrings['thisWeek']!;
  String get allTime => _localizedStrings['allTime']!;
  String get points => _localizedStrings['points']!;
  String get rank => _localizedStrings['rank']!;
  
  // Auth
  String get login => _localizedStrings['login']!;
  String get signUp => _localizedStrings['signUp']!;
  String get email => _localizedStrings['email']!;
  String get password => _localizedStrings['password']!;
  String get confirmPassword => _localizedStrings['confirmPassword']!;
  String get forgotPassword => _localizedStrings['forgotPassword']!;
  String get dontHaveAccount => _localizedStrings['dontHaveAccount']!;
  String get alreadyHaveAccount => _localizedStrings['alreadyHaveAccount']!;
  String get enterEmail => _localizedStrings['enterEmail']!;
  String get enterPassword => _localizedStrings['enterPassword']!;
  String get confirmPasswordHint => _localizedStrings['confirmPasswordHint']!;
  String get invalidEmail => _localizedStrings['invalidEmail']!;
  String get passwordTooShort => _localizedStrings['passwordTooShort']!;
  String get passwordsDontMatch => _localizedStrings['passwordsDontMatch']!;
  
  // Google Account Linking
  String get linkWithGoogle => _localizedStrings['linkWithGoogle']!;
  String get linkWithGoogleDesc => _localizedStrings['linkWithGoogleDesc']!;
  String get linkedWithGoogle => _localizedStrings['linkedWithGoogle']!;
  String get linkedWithGoogleDesc => _localizedStrings['linkedWithGoogleDesc']!;
  String get googleLinkSuccess => _localizedStrings['googleLinkSuccess']!;
  String get googleLinkError => _localizedStrings['googleLinkError']!;
  String get googleLinkCancelled => _localizedStrings['googleLinkCancelled']!;
  String get accountExistsWithDifferentCredential => _localizedStrings['accountExistsWithDifferentCredential']!;
  String get credentialAlreadyInUse => _localizedStrings['credentialAlreadyInUse']!;
  String get appName => _localizedStrings['appName']!;
  String get resetPasswordEmailSent => _localizedStrings['resetPasswordEmailSent']!;
  String get errorOccurred => _localizedStrings['errorOccurred']!;
  String get noRecipesYet => _localizedStrings['noRecipesYet']!;
  
  // Recipe screen specific
  String get recipesBook => _localizedStrings['recipesBook']!;
  String get all => _localizedStrings['all']!;
  String get mainDishes => _localizedStrings['mainDishes']!;
  String get bakeryProducts => _localizedStrings['bakeryProducts']!;
  String get salads => _localizedStrings['salads']!;
  String get desserts => _localizedStrings['desserts']!;
  String get loadingRecipes => _localizedStrings['loadingRecipes']!;
  String get noRecipesFound => _localizedStrings['noRecipesFound']!;
  String get newRecipe => _localizedStrings['newRecipe']!;
  String get prepTime => _localizedStrings['prepTime']!;
  String get prepTimeMinutes => _localizedStrings['prepTimeMinutes']!;
  String get enterRecipeName => _localizedStrings['enterRecipeName']!;
  String get enterIngredients => _localizedStrings['enterIngredients']!;
  String get enterInstructions => _localizedStrings['enterInstructions']!;
  String get enterPrepTime => _localizedStrings['enterPrepTime']!;
  String get enterNumberOnly => _localizedStrings['enterNumberOnly']!;
  String get recipeAddedSuccess => _localizedStrings['recipeAddedSuccess']!;
  String get addPhoto => _localizedStrings['addPhoto']!;
  String get chooseSource => _localizedStrings['chooseSource']!;
  String get camera => _localizedStrings['camera']!;
  String get gallery => _localizedStrings['gallery']!;
  String get recipeCount => _localizedStrings['recipeCount']!;
  String get minutes => _localizedStrings['minutes']!;
  String get you => _localizedStrings['you']!;
  String get beFirstToAddRecipe => _localizedStrings['beFirstToAddRecipe']!;
  String get viewingOtherUserRecipe => _localizedStrings['viewingOtherUserRecipe']!;
  String get confirmDeleteRecipe => _localizedStrings['confirmDeleteRecipe']!;
  
  // Leaderboard extra
  String get statistics => _localizedStrings['statistics']!;
  String get users => _localizedStrings['users']!;
  String get totalPoints => _localizedStrings['totalPoints']!;
  String get lastWeekWinner => _localizedStrings['lastWeekWinner']!;
  
  // Internet connectivity
  String get noInternet => _localizedStrings['noInternet']!;
  String get checkConnection => _localizedStrings['checkConnection']!;
  String get retry => _localizedStrings['retry']!;
  String get exitApp => _localizedStrings['exitApp']!;
  String get internetConnected => _localizedStrings['internetConnected']!;
  String get internetDisconnected => _localizedStrings['internetDisconnected']!;
  String get internetTest => _localizedStrings['internetTest']!;
  String get test => _localizedStrings['test']!;

  Map<String, String> get _localizedStrings {
    switch (locale.languageCode) {
      case 'ru':
        return _ruStrings;
      case 'en':
        return _enStrings;
      default:
        return _uzStrings;
    }
  }

  // O'zbekcha tarjimalar
  static const Map<String, String> _uzStrings = {
    'cancel': 'Bekor qilish',
    'save': 'Saqlash',
    'edit': 'Tahrirlash',
    'delete': 'O\'chirish',
    'update': 'Yangilash',
    'tapToChangeImage': 'Rasmni o\'zgartirish uchun bosing',
    'yes': 'Ha',
    'no': 'Yo\'q',
    'error': 'Xatolik',
    'success': 'Muvaffaqiyatli',
    'loading': 'Yuklanmoqda...',
    'search': 'Qidirish',
    
    'settings': 'Sozlamalar',
    'profileSettings': 'Profilingizni sozlang',
    'appSettings': 'Ilova sozlamalari',
    'language': 'Til',
    'theme': 'Tema',
    'notifications': 'Bildirishnomalar',
    'notificationsDesc': 'Push bildirishnomalarni yoqish',
    'account': 'Hisob',
    'logout': 'Chiqish',
    'logoutDesc': 'Hisobdan chiqish',
    'logoutConfirm': 'Haqiqatan ham chiqmoqchimisiz?',
    'yesLogout': 'Ha, chiqish',
    
    'editUsername': 'Username o\'zgartirish',
    'newUsername': 'Yangi username',
    'usernameChanged': 'Username o\'zgartirildi',
    'usernameEmpty': 'Username bo\'sh bo\'lishi mumkin emas',
    
    'selectAvatar': 'Avatar tanlash',
    'avatarChanged': 'Avatar o\'zgartirildi',
    
    'languageChanged': 'Til o\'zgartirildi',
    'themeChanged': 'Tema o\'zgartirildi',
    'notificationsEnabled': 'Bildirishnomalar yoqildi',
    'notificationsDisabled': 'Bildirishnomalar o\'chirildi',
    
    'lightTheme': 'Yorug\'',
    'darkTheme': 'Qorong\'u',
    'systemTheme': 'Tizim',
    
    'recipes': 'Retseptlar',
    'addRecipe': 'Retsept qo\'shish',
    'editRecipe': 'Retseptni tahrirlash',
    'deleteRecipe': 'Retseptni o\'chirish',
    'deleteRecipeConfirm': 'Retseptni o\'chirmoqchimisiz?',
    'recipeName': 'Retsept nomi',
    'recipeNameHint': 'Masalan: Osh, Lagman',
    'ingredients': 'Ingredientlar',
    'ingredientsHint': 'Kerakli ingredientlar',
    'instructions': 'Tayyorlash yo\'li',
    'instructionsHint': 'Qanday tayyorlanadi',
    'category': 'Kategoriya',
    'selectCategory': 'Kategoriya tanlang',
    'recipeAdded': 'Retsept qo\'shildi',
    'recipeUpdated': 'Retsept yangilandi',
    'recipeDeleted': 'Retsept o\'chirildi',
    'myRecipes': 'Mening retseptlarim',
    'noRecipes': 'Hali retseptlar yo\'q',
    
    'leaderboard': 'Reyting',
    'thisWeek': 'Bu hafta',
    'allTime': 'Umumiy',
    'points': 'Ball',
    'rank': 'O\'rin',
    
    'login': 'Kirish',
    'signUp': 'Ro\'yxatdan o\'tish',
    'email': 'Email',
    'password': 'Parol',
    'confirmPassword': 'Parolni tasdiqlang',
    'forgotPassword': 'Parolni unutdingizmi?',
    'dontHaveAccount': 'Akkauntingiz yo\'qmi?',
    'alreadyHaveAccount': 'Akkauntingiz bormi?',
    'enterEmail': 'Iltimos email kiriting',
    'enterPassword': 'Iltimos parol kiriting',
    'confirmPasswordHint': 'Iltimos parolni tasdiqlang',
    'invalidEmail': 'Noto\'g\'ri email formati',
    'passwordTooShort': 'Parol kamida 6 ta belgidan iborat bo\'lishi kerak',
    'passwordsDontMatch': 'Parollar bir xil emas',
    
    'linkWithGoogle': 'Google bilan ulash',
    'linkWithGoogleDesc': 'Akkauntingizni Google bilan bog\'lang',
    'linkedWithGoogle': 'Google bilan ulangan',
    'linkedWithGoogleDesc': 'Akkauntingiz Google bilan bog\'langan',
    'googleLinkSuccess': 'Google bilan muvaffaqiyatli ulandi!',
    'googleLinkError': 'Google bilan ulanishda xatolik',
    'googleLinkCancelled': 'Google Sign In bekor qilindi',
    'accountExistsWithDifferentCredential': 'Bu Google akkaunt boshqa email bilan ro\'yxatdan o\'tgan',
    'credentialAlreadyInUse': 'Bu Google akkaunt allaqachon boshqa foydalanuvchiga ulangan',
    'appName': 'Retseptlar Kitobi',
    'resetPasswordEmailSent': 'Parolni tiklash havolasi emailingizga yuborildi',
    'errorOccurred': 'Xatolik yuz berdi',
    'noRecipesYet': 'Hali hech kim retsept qo\'shmagan',
    'recipesBook': 'Retseptlar Kitobi',
    'all': 'Barchasi',
    'mainDishes': 'Asosiy taomlar',
    'bakeryProducts': 'Non mahsulotlari',
    'salads': 'Salatlar',
    'desserts': 'Shirin taomlar',
    'loadingRecipes': 'Retseptlar yuklanmoqda...',
    'noRecipesFound': 'Hozircha retseptlar yo\'q',
    'newRecipe': 'Yangi Retsept',
    'prepTime': 'Tayyorlash vaqti',
    'prepTimeMinutes': 'Tayyorlash vaqti (daqiqa)',
    'enterRecipeName': 'Iltimos retsept nomini kiriting',
    'enterIngredients': 'Iltimos masalliqlarni kiriting',
    'enterInstructions': 'Iltimos tayyorlash tartibini kiriting',
    'enterPrepTime': 'Iltimos vaqtni kiriting',
    'enterNumberOnly': 'Faqat raqam kiriting',
    'recipeAddedSuccess': '✅ Retsept saqlandi! +100 ball qo\'shildi',
    'addPhoto': 'Rasm qo\'shish',
    'chooseSource': 'Rasmni tanlang',
    'camera': 'Kamera',
    'gallery': 'Galereya',
    'recipeCount': 'ta retsept',
    'minutes': 'daqiqa',
    'you': 'Siz',
    'beFirstToAddRecipe': 'Birinchi bo\'lib retsept qo\'shing!',
    'viewingOtherUserRecipe': 'Boshqa foydalanuvchining retseptini ko\'rmoqdasiz',
    'confirmDeleteRecipe': 'Ushbu retseptni o\'chirishni xohlaysizmi?',
    'statistics': 'Statistika',
    'users': 'Foydalanuvchilar',
    'totalPoints': 'Jami ballar',
    'lastWeekWinner': 'O\'tgan hafta g\'olibi',
    
    // Internet connectivity
    'noInternet': 'Internet yo\'q',
    'checkConnection': 'Internet ulanishingizni tekshiring.\nMobil internet yoki Wi-Fi\'ga ulang.',
    'retry': 'Qayta urinish',
    'exitApp': 'Ilovadan chiqish',
    'internetConnected': 'Internet ulangan ✓',
    'internetDisconnected': 'Internet yo\'q ✗',
    'internetTest': 'Internet Test',
    'test': 'Test',
  };

  // Ruscha tarjimalar
  static const Map<String, String> _ruStrings = {
    'cancel': 'Отмена',
    'save': 'Сохранить',
    'edit': 'Редактировать',
    'delete': 'Удалить',
    'update': 'Обновить',
    'tapToChangeImage': 'Нажмите чтобы изменить фото',
    'yes': 'Да',
    'no': 'Нет',
    'error': 'Ошибка',
    'success': 'Успешно',
    'loading': 'Загрузка...',
    'search': 'Поиск',
    
    'settings': 'Настройки',
    'profileSettings': 'Настройте свой профиль',
    'appSettings': 'Настройки приложения',
    'language': 'Язык',
    'theme': 'Тема',
    'notifications': 'Уведомления',
    'notificationsDesc': 'Включить push-уведомления',
    'account': 'Аккаунт',
    'logout': 'Выйти',
    'logoutDesc': 'Выйти из аккаунта',
    'logoutConfirm': 'Вы действительно хотите выйти?',
    'yesLogout': 'Да, выйти',
    
    'editUsername': 'Изменить имя пользователя',
    'newUsername': 'Новое имя',
    'usernameChanged': 'Имя изменено',
    'usernameEmpty': 'Имя не может быть пустым',
    
    'selectAvatar': 'Выберите аватар',
    'avatarChanged': 'Аватар изменен',
    
    'languageChanged': 'Язык изменен',
    'themeChanged': 'Тема изменена',
    'notificationsEnabled': 'Уведомления включены',
    'notificationsDisabled': 'Уведомления выключены',
    
    'lightTheme': 'Светлая',
    'darkTheme': 'Темная',
    'systemTheme': 'Системная',
    
    'recipes': 'Рецепты',
    'addRecipe': 'Добавить рецепт',
    'editRecipe': 'Редактировать рецепт',
    'deleteRecipe': 'Удалить рецепт',
    'deleteRecipeConfirm': 'Удалить этот рецепт?',
    'recipeName': 'Название рецепта',
    'recipeNameHint': 'Например: Плов, Лагман',
    'ingredients': 'Ингредиенты',
    'ingredientsHint': 'Необходимые ингредиенты',
    'instructions': 'Способ приготовления',
    'instructionsHint': 'Как готовить',
    'category': 'Категория',
    'selectCategory': 'Выберите категорию',
    'recipeAdded': 'Рецепт добавлен',
    'recipeUpdated': 'Рецепт обновлен',
    'recipeDeleted': 'Рецепт удален',
    'myRecipes': 'Мои рецепты',
    'noRecipes': 'Рецептов пока нет',
    
    'leaderboard': 'Рейтинг',
    'thisWeek': 'Эта неделя',
    'allTime': 'Всё время',
    'points': 'Баллы',
    'rank': 'Место',
    
    'login': 'Войти',
    'signUp': 'Регистрация',
    'email': 'Email',
    'password': 'Пароль',
    'confirmPassword': 'Подтвердите пароль',
    'forgotPassword': 'Забыли пароль?',
    'dontHaveAccount': 'Нет аккаунта?',
    'alreadyHaveAccount': 'Уже есть аккаунт?',
    'enterEmail': 'Введите email',
    'enterPassword': 'Введите пароль',
    'confirmPasswordHint': 'Подтвердите пароль',
    'invalidEmail': 'Неверный формат email',
    'passwordTooShort': 'Пароль должен содержать минимум 6 символов',
    'passwordsDontMatch': 'Пароли не совпадают',
    
    'linkWithGoogle': 'Привязать Google',
    'linkWithGoogleDesc': 'Привяжите аккаунт к Google',
    'linkedWithGoogle': 'Привязан к Google',
    'linkedWithGoogleDesc': 'Ваш аккаунт привязан к Google',
    'googleLinkSuccess': 'Успешно привязано к Google!',
    'googleLinkError': 'Ошибка привязки к Google',
    'googleLinkCancelled': 'Вход через Google отменен',
    'accountExistsWithDifferentCredential': 'Этот Google аккаунт уже зарегистрирован с другим email',
    'credentialAlreadyInUse': 'Этот Google аккаунт уже привязан к другому пользователю',
    'appName': 'Книга Рецептов',
    'resetPasswordEmailSent': 'Ссылка для сброса пароля отправлена на email',
    'errorOccurred': 'Произошла ошибка',
    'noRecipesYet': 'Пока никто не добавил рецепты',
    'recipesBook': 'Книга Рецептов',
    'all': 'Все',
    'mainDishes': 'Основные блюда',
    'bakeryProducts': 'Хлебобулочные изделия',
    'salads': 'Салаты',
    'desserts': 'Десерты',
    'loadingRecipes': 'Загрузка рецептов...',
    'noRecipesFound': 'Рецептов пока нет',
    'newRecipe': 'Новый Рецепт',
    'prepTime': 'Время приготовления',
    'prepTimeMinutes': 'Время приготовления (минут)',
    'enterRecipeName': 'Пожалуйста введите название рецепта',
    'enterIngredients': 'Пожалуйста введите ингредиенты',
    'enterInstructions': 'Пожалуйста введите способ приготовления',
    'enterPrepTime': 'Пожалуйста введите время',
    'enterNumberOnly': 'Вводите только числа',
    'recipeAddedSuccess': '✅ Рецепт сохранен! +100 баллов',
    'addPhoto': 'Добавить фото',
    'chooseSource': 'Выберите фото',
    'camera': 'Камера',
    'gallery': 'Галерея',
    'recipeCount': 'рецепт(ов)',
    'minutes': 'минут',
    'you': 'Вы',
    'beFirstToAddRecipe': 'Добавьте первый рецепт!',
    'confirmDeleteRecipe': 'Вы действительно хотите удалить этот рецепт?',
    'statistics': 'Статистика',
    'users': 'Пользователи',
    'totalPoints': 'Всего баллов',
    'lastWeekWinner': 'Победитель прошлой недели',
    
    // Internet connectivity
    'noInternet': 'Нет интернета',
    'checkConnection': 'Проверьте подключение к интернету.\nПодключитесь к мобильному интернету или Wi-Fi.',
    'retry': 'Повторить',
    'exitApp': 'Выйти из приложения',
    'internetConnected': 'Интернет подключен ✓',
    'internetDisconnected': 'Нет интернета ✗',
    'internetTest': 'Тест интернета',
    'test': 'Тест',
  };

  // Inglizcha tarjimalar
  static const Map<String, String> _enStrings = {
    'cancel': 'Cancel',
    'save': 'Save',
    'edit': 'Edit',
    'delete': 'Delete',
    'update': 'Update',
    'tapToChangeImage': 'Tap to change image',
    'yes': 'Yes',
    'no': 'No',
    'error': 'Error',
    'success': 'Success',
    'loading': 'Loading...',
    'search': 'Search',
    
    'settings': 'Settings',
    'profileSettings': 'Customize your profile',
    'appSettings': 'App Settings',
    'language': 'Language',
    'theme': 'Theme',
    'notifications': 'Notifications',
    'notificationsDesc': 'Enable push notifications',
    'account': 'Account',
    'logout': 'Logout',
    'logoutDesc': 'Sign out from account',
    'logoutConfirm': 'Are you sure you want to logout?',
    'yesLogout': 'Yes, logout',
    
    'editUsername': 'Edit Username',
    'newUsername': 'New username',
    'usernameChanged': 'Username changed',
    'usernameEmpty': 'Username cannot be empty',
    
    'selectAvatar': 'Select Avatar',
    'avatarChanged': 'Avatar changed',
    
    'languageChanged': 'Language changed',
    'themeChanged': 'Theme changed',
    'notificationsEnabled': 'Notifications enabled',
    'notificationsDisabled': 'Notifications disabled',
    
    'lightTheme': 'Light',
    'darkTheme': 'Dark',
    'systemTheme': 'System',
    
    'recipes': 'Recipes',
    'addRecipe': 'Add Recipe',
    'editRecipe': 'Edit Recipe',
    'deleteRecipe': 'Delete Recipe',
    'deleteRecipeConfirm': 'Delete this recipe?',
    'recipeName': 'Recipe Name',
    'recipeNameHint': 'e.g., Plov, Lagman',
    'ingredients': 'Ingredients',
    'ingredientsHint': 'Required ingredients',
    'instructions': 'Instructions',
    'instructionsHint': 'How to cook',
    'category': 'Category',
    'selectCategory': 'Select category',
    'recipeAdded': 'Recipe added',
    'recipeUpdated': 'Recipe updated',
    'recipeDeleted': 'Recipe deleted',
    'myRecipes': 'My Recipes',
    'noRecipes': 'No recipes yet',
    
    'leaderboard': 'Leaderboard',
    'thisWeek': 'This Week',
    'allTime': 'All Time',
    'points': 'Points',
    'rank': 'Rank',
    
    'login': 'Login',
    'signUp': 'Sign Up',
    'email': 'Email',
    'password': 'Password',
    'confirmPassword': 'Confirm Password',
    'forgotPassword': 'Forgot Password?',
    'dontHaveAccount': 'Don\'t have an account?',
    'alreadyHaveAccount': 'Already have an account?',
    'enterEmail': 'Please enter email',
    'enterPassword': 'Please enter password',
    'confirmPasswordHint': 'Please confirm password',
    'invalidEmail': 'Invalid email format',
    'passwordTooShort': 'Password must be at least 6 characters',
    'passwordsDontMatch': 'Passwords don\'t match',
    
    'linkWithGoogle': 'Link with Google',
    'linkWithGoogleDesc': 'Link your account with Google',
    'linkedWithGoogle': 'Linked with Google',
    'linkedWithGoogleDesc': 'Your account is linked with Google',
    'googleLinkSuccess': 'Successfully linked with Google!',
    'googleLinkError': 'Error linking with Google',
    'googleLinkCancelled': 'Google Sign In cancelled',
    'accountExistsWithDifferentCredential': 'This Google account is already registered with different email',
    'credentialAlreadyInUse': 'This Google account is already linked to another user',
    'appName': 'Recipe Book',
    'resetPasswordEmailSent': 'Password reset link has been sent to your email',
    'errorOccurred': 'An error occurred',
    'noRecipesYet': 'Nobody has added recipes yet',
    'recipesBook': 'Recipe Book',
    'all': 'All',
    'mainDishes': 'Main Dishes',
    'bakeryProducts': 'Bakery Products',
    'salads': 'Salads',
    'desserts': 'Desserts',
    'loadingRecipes': 'Loading recipes...',
    'noRecipesFound': 'No recipes yet',
    'newRecipe': 'New Recipe',
    'prepTime': 'Prep Time',
    'prepTimeMinutes': 'Prep Time (minutes)',
    'enterRecipeName': 'Please enter recipe name',
    'enterIngredients': 'Please enter ingredients',
    'enterInstructions': 'Please enter instructions',
    'enterPrepTime': 'Please enter time',
    'enterNumberOnly': 'Enter numbers only',
    'recipeAddedSuccess': '✅ Recipe saved! +100 points added',
    'addPhoto': 'Add Photo',
    'chooseSource': 'Choose Photo',
    'camera': 'Camera',
    'gallery': 'Gallery',
    'recipeCount': 'recipe(s)',
    'minutes': 'minutes',
    'you': 'You',
    'beFirstToAddRecipe': 'Be the first to add a recipe!',
    'confirmDeleteRecipe': 'Do you want to delete this recipe?',
    'statistics': 'Statistics',
    'users': 'Users',
    'totalPoints': 'Total Points',
    'lastWeekWinner': 'Last Week\'s Winner',
    
    // Internet connectivity
    'noInternet': 'No Internet',
    'checkConnection': 'Check your internet connection.\nConnect to mobile data or Wi-Fi.',
    'retry': 'Retry',
    'exitApp': 'Exit App',
    'internetConnected': 'Internet connected ✓',
    'internetDisconnected': 'No internet ✗',
    'internetTest': 'Internet Test',
    'test': 'Test',
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['uz', 'ru', 'en'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
