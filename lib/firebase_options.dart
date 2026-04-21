import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions não suporta a plataforma: $defaultTargetPlatform',
        );
    }
  }

  // ── Web ──────────────────────────────────────────────────────────────────
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAKHH6PapWiocY_1Au1ik0mIn9wToFB-CA',
    authDomain: 'projeto-mobile-c3aa5.firebaseapp.com',
    projectId: 'projeto-mobile-c3aa5',
    storageBucket: 'projeto-mobile-c3aa5.firebasestorage.app',
    messagingSenderId: '978397131493',
    appId: '1:978397131493:web:3fb7ba8902f4bba53fda0c',
  );

  // ── Android ───────────────────────────────────────────────────────────────
  // Essas opções são lidas automaticamente via google-services.json.
  // O arquivo google-services.json deve estar em android/app/.
  // Baixe-o no Firebase Console → Configurações do projeto → Android.
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCDdHZwQcDKQ77UjDBr0CBaqglmhpGJHYc',
    appId: '1:978397131493:android:31e511deaa7d51803fda0c',
    messagingSenderId: '978397131493',
    projectId: 'projeto-mobile-c3aa5',
    storageBucket: 'projeto-mobile-c3aa5.firebasestorage.app',
  );

  // ── iOS ───────────────────────────────────────────────────────────────────
  // Baixe o GoogleService-Info.plist no Firebase Console → iOS.
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAKHH6PapWiocY_1Au1ik0mIn9wToFB-CA',
    appId: '1:978397131493:ios:SUBSTITUIR_PELO_APP_ID_IOS',
    messagingSenderId: '978397131493',
    projectId: 'projeto-mobile-c3aa5',
    storageBucket: 'projeto-mobile-c3aa5.firebasestorage.app',
    iosBundleId: 'projectmarcio.facef',
  );
}
