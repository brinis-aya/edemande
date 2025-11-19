// File: lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      // Web configuration
      return FirebaseOptions(
        apiKey: 'YOUR_FIREBASE_API_KEY',
        authDomain: 'your-firebase-project.firebaseapp.com',
        projectId: 'your-firebase-project',
        storageBucket: 'your-firebase-project.firebasestorage.app',
        messagingSenderId: '000000000000',
        appId: '1:000000000000:web:0000000000000000000000',
      );
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        // Add Android config if you have
        return FirebaseOptions(
          apiKey: 'YOUR_ANDROID_API_KEY',
          appId: 'YOUR_ANDROID_APP_ID',
          messagingSenderId: 'YOUR_ANDROID_MESSAGING_SENDER_ID',
          projectId: 'your-firebase-project',
          storageBucket: 'your-firebase-project.firebasestorage.app',
        );
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        // Add iOS/macOS config if you have
        return FirebaseOptions(
          apiKey: 'YOUR_IOS_API_KEY',
          appId: 'YOUR_IOS_APP_ID',
          messagingSenderId: 'YOUR_IOS_MESSAGING_SENDER_ID',
          projectId: 'your-firebase-project',
          storageBucket: 'your-firebase-project.firebasestorage.app',
          iosBundleId: 'YOUR_IOS_BUNDLE_ID',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }
}
