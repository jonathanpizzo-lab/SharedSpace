import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAzwZacq-suIO3L7uW3xEQ8acUq7bOadTA",
            authDomain: "shared-space-ag6fgp.firebaseapp.com",
            projectId: "shared-space-ag6fgp",
            storageBucket: "shared-space-ag6fgp.firebasestorage.app",
            messagingSenderId: "851757273605",
            appId: "1:851757273605:web:4ae761d704c23176d0026c",
            measurementId: "G-JVJ7JY5XEZ"));
  } else {
    await Firebase.initializeApp();
  }
}
