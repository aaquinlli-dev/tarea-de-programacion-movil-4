import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Esta aplicación no está configurada para Web.',
      );
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;

      default:
        throw UnsupportedError(
          'Esta plataforma no está soportada.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBVAErHJchbxpVbVNYoT2LGUKKSa9mKeU4',
    appId: '1:1041818379869:android:7b2377c24626d7cc204fb4',
    messagingSenderId: '1041818379869',
    projectId: 'camara-y-foto',
    storageBucket: 'camara-y-foto.firebasestorage.app',
  );
}