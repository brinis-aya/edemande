// File: lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show kIsWeb; //bool qui dit si l’app tourne sur le Web

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (!kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions are not supported for this platform.',
      );
    }

    // Web  configuration
    return FirebaseOptions(
      apiKey: 'YOUR_FIREBASE_API_KEY', //clé API publique
      authDomain:
          'your-firebase-project.firebaseapp.com', //authentification Firebase pour web
      projectId: 'your-firebase-project', //ID du projet Firebase unique
      storageBucket:
          'your-firebase-project.firebasestorage.app', //stockage de fichiers ** useless
      messagingSenderId: '000000000000', // messaging id firebase ** useless
      appId:
          '1:000000000000:web:0000000000000000000000', //identifiant unique de app web
    );
  }
}
