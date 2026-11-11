import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyC_erd-2eGjH6a3U1ZnLuzbwpqJ4o9mx7Y",
            authDomain: "talent-tribe-bmgk15.firebaseapp.com",
            projectId: "talent-tribe-bmgk15",
            storageBucket: "talent-tribe-bmgk15.appspot.com",
            messagingSenderId: "587479293947",
            appId: "1:587479293947:web:4cbc5ce3b65758ac8ef55e"));
  } else {
    await Firebase.initializeApp();
  }
}
