// File generated for PlyConnect Firebase Configuration.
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
      default:
        return android;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBr14RC64m43wfV3LDZVv2t1m6d01CSvUo',
    appId: '1:985346615518:web:0b72ae208a40a1986c7a4f',
    messagingSenderId: '985346615518',
    projectId: 'plyconnect-1ba33',
    authDomain: 'plyconnect-1ba33.firebaseapp.com',
    storageBucket: 'plyconnect-1ba33.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBr14RC64m43wfV3LDZVv2t1m6d01CSvUo',
    appId: '1:985346615518:android:0b72ae208a40a1986c7a4f',
    messagingSenderId: '985346615518',
    projectId: 'plyconnect-1ba33',
    storageBucket: 'plyconnect-1ba33.firebasestorage.app',
  );
}
