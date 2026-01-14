import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAOSZ6tgGEsJWk8dJok_Ubitinv0DaUHGw',
    appId: '1:367807155654:web:3ad9befc82e789716e36c7',
    messagingSenderId: '367807155654',
    projectId: 'recipe-book-7c33f',
    authDomain: 'recipe-book-7c33f.firebaseapp.com',
    storageBucket: 'recipe-book-7c33f.firebasestorage.app',
    measurementId: 'G-HLLWC8HDCS',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAsLh2FlIBGkh0aIXCaC5CEcWw6h7UMsfE',
    appId: '1:367807155654:android:32a0b8bb92c531cb6e36c7',
    messagingSenderId: '367807155654',
    projectId: 'recipe-book-7c33f',
    storageBucket: 'recipe-book-7c33f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCGQ6MjJFsVwiq9wCm0CWKp5V2NbdbmOu8',
    appId: '1:367807155654:ios:155151b27394bc776e36c7',
    messagingSenderId: '367807155654',
    projectId: 'recipe-book-7c33f',
    storageBucket: 'recipe-book-7c33f.firebasestorage.app',
    androidClientId: '367807155654-2j3jdogdkojq829uuf67he89rppuvb1o.apps.googleusercontent.com',
    iosClientId: '367807155654-qe2a4d0nbaq02a4m21nhtiei86sjjsv1.apps.googleusercontent.com',
    iosBundleId: 'com.example.apk',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCGQ6MjJFsVwiq9wCm0CWKp5V2NbdbmOu8',
    appId: '1:367807155654:ios:155151b27394bc776e36c7',
    messagingSenderId: '367807155654',
    projectId: 'recipe-book-7c33f',
    storageBucket: 'recipe-book-7c33f.firebasestorage.app',
    androidClientId: '367807155654-2j3jdogdkojq829uuf67he89rppuvb1o.apps.googleusercontent.com',
    iosClientId: '367807155654-qe2a4d0nbaq02a4m21nhtiei86sjjsv1.apps.googleusercontent.com',
    iosBundleId: 'com.example.apk',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAOSZ6tgGEsJWk8dJok_Ubitinv0DaUHGw',
    appId: '1:367807155654:web:a3d8efd640310b8f6e36c7',
    messagingSenderId: '367807155654',
    projectId: 'recipe-book-7c33f',
    authDomain: 'recipe-book-7c33f.firebaseapp.com',
    storageBucket: 'recipe-book-7c33f.firebasestorage.app',
    measurementId: 'G-DF63KE5CB1',
  );

}