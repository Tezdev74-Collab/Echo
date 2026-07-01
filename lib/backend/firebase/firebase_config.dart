import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCwLMYH8oewCqbuVYRjOtyp8nuJfY7W5Qw",
            authDomain: "echo-hhsrks.firebaseapp.com",
            projectId: "echo-hhsrks",
            storageBucket: "echo-hhsrks.firebasestorage.app",
            messagingSenderId: "711045258768",
            appId: "1:711045258768:web:69f4db1912583f3e337495"));
  } else {
    await Firebase.initializeApp();
  }
}
