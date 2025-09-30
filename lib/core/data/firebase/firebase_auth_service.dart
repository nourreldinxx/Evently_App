import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
 static FirebaseAuth auth = FirebaseAuth.instance;

  static Future<void> createAccountWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
    }) async {
      await auth
          .createUserWithEmailAndPassword(email: email, password: password)
          .then((value) {
        value.user!.updateDisplayName(name);
      });
    }
  }
