import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:my_poc/core/error/failures.dart';

class AuthService {
  static final fb.FirebaseAuth _auth = fb.FirebaseAuth.instance;

  static Stream<fb.User?> authStateChanges() => _auth.authStateChanges();

  static fb.User? get currentUser => _auth.currentUser;

  static Future<fb.User> signInWithEmail(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return credential.user!;
    } on fb.FirebaseAuthException catch (e) {
      throw AuthFailure(_mapFirebaseError(e.code));
    }
  }

  static Future<fb.User> signUpWithEmail(String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return credential.user!;
    } on fb.FirebaseAuthException catch (e) {
      throw AuthFailure(_mapFirebaseError(e.code));
    }
  }

  static Future<void> signOut() async {
    await _auth.signOut();
  }

  static String _mapFirebaseError(String code) {
    switch (code) {
      case 'user-not-found':
      case 'wrong-password':
        return 'Invalid email or password';
      case 'email-already-in-use':
        return 'Email already registered';
      case 'weak-password':
        return 'Password should be at least 6 characters';
      case 'invalid-email':
        return 'Invalid email address';
      default:
        return 'Authentication failed. Please try again.';
    }
  }
}