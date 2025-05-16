import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  // TODO instance of auth
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // TODO sign in
  Future<UserCredential> signInWithEmailPassword(String email, password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }
}
