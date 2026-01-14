import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb, kDebugMode;
import 'firebase_options.dart';
import 'screens/splash_screen.dart';
import 'utils/theme_provider.dart';
import 'utils/locale_provider.dart';
import 'utils/app_localizations.dart';
import 'core/services/points_service.dart';
import 'package:apk/services/connectivity_service.dart';

// Notification service faqat mobile platformalar uchun
// ignore: unused_import
import 'core/services/notification_service.dart' if (dart.library.html) 'utils/web_notification_stub.dart';

void main() async {
  // Ensure Flutter is initialized first
  WidgetsFlutterBinding.ensureInitialized();
  
  // XATOLIKLARNI USHLASH - global error handler
  FlutterError.onError = (FlutterErrorDetails details) {
    // Faqat development modeda ko'rsatamiz
    if (kDebugMode) {
      FlutterError.presentError(details);
      debugPrint('🔥 Flutter Error: ${details.exception}');
      debugPrint('📍 Stack: ${details.stack}');
    }
  };
  
  // Set preferred orientations (faqat mobile uchun)
  try {
    if (!kIsWeb) {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      
      // Set status bar style
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
        ),
      );
    }
  } catch (e) {
    if (kDebugMode) {
      debugPrint('⚠️ Orientation error: $e');
    }
  }
  
  // Initialize Firebase with error handling
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    
    if (kDebugMode) {
      debugPrint('✅ Firebase initialized successfully');
    }
    
    // Firebase Auth persistence settings
    try {
      await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('⚠️ Persistence setting error: $e');
      }
    }
    
    // Initialize Notifications faqat mobile platformalarda
    if (!kIsWeb) {
      try {
        // Auth state listener - bir marta qo'shamiz
        FirebaseAuth.instance.authStateChanges().listen((user) {
          if (user != null) {
            // Notifications
            try {
              NotificationService().initialize(user.uid);
              if (kDebugMode) {
                debugPrint('🔔 Notifications initialized for user: ${user.uid}');
              }
            } catch (e) {
              if (kDebugMode) {
                debugPrint('⚠️ Notification init error: $e');
              }
            }
            
            // Daily streak
            try {
              final pointsService = PointsService();
              pointsService.checkAndUpdateDailyStreak(user.uid).then((_) {
                if (kDebugMode) {
                  debugPrint('✅ Daily streak checked for: ${user.uid}');
                }
              }).catchError((e) {
                if (kDebugMode) {
                  debugPrint('⚠️ Daily streak error: $e');
                }
              });
            } catch (e) {
              if (kDebugMode) {
                debugPrint('⚠️ Streak check error: $e');
              }
            }
          }
        }, onError: (error) {
          if (kDebugMode) {
            debugPrint('⚠️ Auth state listener error: $error');
          }
        });
      } catch (e) {
        if (kDebugMode) {
          debugPrint('⚠️ Auth listener setup error: $e');
        }
      }
    }
  } catch (e, stackTrace) {
    if (kDebugMode) {
      debugPrint('❌ Firebase initialization error: $e');
      debugPrint('📍 Stack: $stackTrace');
    }
  }
  
  runApp(const RecipeBookApp());
}

class RecipeBookApp extends StatelessWidget {
  const RecipeBookApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // MultiProvider bilan ThemeProvider va LocaleProvider ni butun ilovaga ta'minlaymiz
    return MultiProvider(
      providers: [
        // Theme Provider - barcha screenlarda tema o'zgarishini kuzatadi
        ChangeNotifierProvider(
          create: (context) => ThemeProvider(),
          lazy: false, // Darhol yuklanadi
        ),
        // Locale Provider - barcha screenlarda til o'zgarishini kuzatadi
        ChangeNotifierProvider(
          create: (context) => LocaleProvider(),
          lazy: false, // Darhol yuklanadi
        ),
        // Connectivity Service - internet holatini kuzatadi
        ChangeNotifierProvider(
          create: (context) => ConnectivityService(),
          lazy: false, // Darhol yuklanadi
        ),
      ],
      // Consumer2 - ikkala provider'ni tinglab turadi
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, child) {
          return MaterialApp(
            title: 'Retseptlar Kitobi',
            debugShowCheckedModeBanner: false,
            
            // Tema sozlamalari - real-time yangilanadi
            theme: ThemeProvider.lightTheme,
            darkTheme: ThemeProvider.darkTheme,
            themeMode: themeProvider.themeMode,
            
            // Til sozlamalari - real-time yangilanadi
            locale: localeProvider.locale,
            supportedLocales: const [
              Locale('uz', ''),
              Locale('ru', ''),
              Locale('en', ''),
            ],
            
            // Lokalizatsiya delegatlari
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            
            // Home screen
            home: const SplashScreen(),
            
            // Global navigation key (agar kerak bo'lsa)
            navigatorKey: NavigationService.navigatorKey,
            
            // Error builder - xatolarni chiroyli ko'rsatish
            builder: (context, widget) {
              ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
                return Scaffold(
                  body: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 60,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Xatolik yuz berdi',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        if (kDebugMode) ...[
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Text(
                              errorDetails.exception.toString(),
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              };
              return widget!;
            },
          );
        },
      ),
    );
  }
}

/// Navigation Service - global navigation uchun
class NavigationService {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  
  static BuildContext? get context => navigatorKey.currentContext;
  
  static Future<dynamic>? navigateTo(String routeName) {
    return navigatorKey.currentState?.pushNamed(routeName);
  }
  
  static void goBack() {
    return navigatorKey.currentState?.pop();
  }
}
