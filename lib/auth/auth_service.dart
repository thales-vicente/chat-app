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

  // TODO sign up
  Future<UserCredential> signUoWithEmailPassword(String email, password) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  // TODO sing out
  Future<void> signOut() async {
    return await _auth.signOut();
  }

  // TODO errors
}
