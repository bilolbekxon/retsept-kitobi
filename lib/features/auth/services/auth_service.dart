import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:apk/core/services/preferences_service.dart';
import 'package:apk/features/profile/models/user_profile.dart';
import 'package:apk/features/profile/models/user_settings.dart';
import 'package:apk/utils/constants.dart';

class AuthService {
  // Singleton pattern
  static final AuthService _instance = AuthService._internal();
  
  factory AuthService() {
    return _instance;
  }
  
  AuthService._internal();

  // Firebase Auth instance
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final PreferencesService _prefsService = PreferencesService();
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Auth state changes stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign up with email and password
  Future<UserCredential?> signUpWithEmailPassword(
    String email, 
    String password, {
    String? username,
  }) async {
    try {
      print('🔐 Ro\'yxatdan o\'tish boshlandi...');
      print('📧 Email: $email');
      
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Save email to SharedPreferences
      await _prefsService.saveEmail(email);
      
      // User profile yaratish
      final userId = userCredential.user!.uid;
      final defaultUsername = username ?? email.split('@')[0]; // Username yoki email'dan yaratish
      
      final userProfile = UserProfile(
        id: userId,
        username: defaultUsername,
        email: email,
        avatarUrl: AppConstants.defaultAvatarPath,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      // Firestore'ga saqlash - Profile va Settings birga
      final defaultSettings = UserSettings.defaultSettings(userId);
      
      final userData = {
        ...userProfile.toFirestore(),
        ...defaultSettings.toFirestore(),
      };
      
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .set(userData);
      
      print('✅ User profile va settings yaratildi!');
      print('✅ Ro\'yxatdan o\'tish muvaffaqiyatli!');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('❌ FirebaseAuthException: ${e.code}');
      throw _handleAuthException(e);
    } catch (e) {
      print('❌ Noma\'lum xatolik: $e');
      throw 'Kutilmagan xatolik yuz berdi. Iltimos qayta urinib ko\'ring.';
    }
  }

  // Sign in with email and password
  Future<UserCredential?> signInWithEmailPassword(String email, String password) async {
    try {
      print('🔐 Login boshlandi...');
      print('📧 Email: $email');
      
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Save email to SharedPreferences
      await _prefsService.saveEmail(email);
      
      print('✅ Login muvaffaqiyatli!');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('❌ FirebaseAuthException: ${e.code}');
      throw _handleAuthException(e);
    } catch (e) {
      print('❌ Noma\'lum xatolik: $e');
      throw 'Kutilmagan xatolik yuz berdi. Iltimos qayta urinib ko\'ring.';
    }
  }

  // Link existing account with Google
  Future<UserCredential?> linkWithGoogle() async {
    try {
      print('🔗 Google bilan bog\'lash boshlandi...');
      
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw 'Foydalanuvchi topilmadi';
      }
      
      // Google Sign In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      if (googleUser == null) {
        print('⚠️ Foydalanuvchi Google Sign In ni bekor qildi');
        return null;
      }
      
      print('📧 Google User: ${googleUser.email}');
      
      // Google authentication olish
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      
      // Firebase credential yaratish
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      
      // Mavjud akkauntga Google credential bog'lash
      final UserCredential userCredential = await currentUser.linkWithCredential(credential);
      
      print('✅ Google bilan bog\'lash muvaffaqiyatli!');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('❌ FirebaseAuthException: ${e.code}');
      throw _handleAuthException(e);
    } catch (e) {
      print('❌ Google bilan bog\'lashda xatolik: $e');
      throw 'Google bilan bog\'lashda xatolik: $e';
    }
  }

  // Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      print('🔐 Google Sign In boshlandi...');
      
      // Google Sign In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      if (googleUser == null) {
        print('⚠️ Foydalanuvchi Google Sign In ni bekor qildi');
        return null;
      }
      
      print('📧 Google User: ${googleUser.email}');
      
      // Google authentication olish
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      
      // Firebase credential yaratish
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      
      // Firebase'ga kirish
      final UserCredential userCredential = await _auth.signInWithCredential(credential);
      
      // Email saqlash
      await _prefsService.saveEmail(googleUser.email);
      
      // Foydalanuvchi profili bormi tekshirish
      final userId = userCredential.user!.uid;
      final userDoc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();
      
      // Agar profil yo'q bo'lsa, yaratish
      if (!userDoc.exists) {
        print('🆕 Yangi Google foydalanuvchi - profil yaratilmoqda...');
        
        final userProfile = UserProfile(
          id: userId,
          username: googleUser.displayName ?? googleUser.email.split('@')[0],
          email: googleUser.email,
          avatarUrl: googleUser.photoUrl ?? AppConstants.defaultAvatarPath,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        
        final defaultSettings = UserSettings.defaultSettings(userId);
        
        final userData = {
          ...userProfile.toFirestore(),
          ...defaultSettings.toFirestore(),
        };
        
        await _firestore
            .collection(AppConstants.usersCollection)
            .doc(userId)
            .set(userData);
        
        print('✅ Google foydalanuvchi profili yaratildi!');
      }
      
      print('✅ Google Sign In muvaffaqiyatli!');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('❌ FirebaseAuthException: ${e.code}');
      throw _handleAuthException(e);
    } catch (e) {
      print('❌ Google Sign In xatolik: $e');
      throw 'Google Sign In xatolik yuz berdi: $e';
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      // Google'dan ham chiqish
      await _googleSignIn.signOut();
      await _auth.signOut();
      // Clear preferences when signing out
      await _prefsService.clearAll();
      print('✅ Chiqish muvaffaqiyatli');
    } catch (e) {
      print('❌ Chiqishda xatolik: $e');
      throw 'Chiqishda xatolik yuz berdi.';
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      print('📧 Parol tiklash emaili yuborilmoqda: $email');
      await _auth.sendPasswordResetEmail(email: email);
      print('✅ Email yuborildi');
    } on FirebaseAuthException catch (e) {
      print('❌ FirebaseAuthException: ${e.code}');
      throw _handleAuthException(e);
    } catch (e) {
      print('❌ Parolni tiklashda xatolik: $e');
      throw 'Parolni tiklashda xatolik yuz berdi.';
    }
  }

  // Handle Firebase Auth exceptions
  String _handleAuthException(FirebaseAuthException e) {
    print('🔍 Xato kodi: ${e.code}');
    print('🔍 Xato xabari: ${e.message}');
    
    switch (e.code) {
      case 'weak-password':
        return 'Parol juda zaif. Kamida 6 ta belgi kiriting.';
      case 'email-already-in-use':
        return 'Bu email allaqachon ro\'yxatdan o\'tgan.';
      case 'user-not-found':
        return 'Foydalanuvchi topilmadi. Iltimos ro\'yxatdan o\'ting.';
      case 'wrong-password':
        return 'Noto\'g\'ri parol. Qaytadan urinib ko\'ring.';
      case 'invalid-email':
        return 'Noto\'g\'ri email formati.';
      case 'invalid-credential':
        return 'Email yoki parol noto\'g\'ri. Qaytadan tekshiring.';
      case 'user-disabled':
        return 'Bu akkaunt o\'chirib qo\'yilgan.';
      case 'too-many-requests':
        return 'Juda ko\'p urinish. Keyinroq qayta urinib ko\'ring.';
      case 'operation-not-allowed':
        return 'Bu operatsiya ruxsat etilmagan. Admin bilan bog\'laning.';
      case 'network-request-failed':
        return 'Internetga ulanishda xatolik. Tarmoqni tekshiring.';
      default:
        return 'Xatolik: ${e.message ?? "Noma\'lum xatolik yuz berdi"}';
    }
  }
}
