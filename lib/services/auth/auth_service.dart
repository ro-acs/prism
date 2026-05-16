import 'package:firebase_auth/firebase_auth.dart';

import '../user/user_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final UserService _userService = UserService();

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> register({
    required String email,
    required String password,
  }) async {
    final result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // 🔥 CREATE FIRESTORE PROFILE AUTOMATICALLY
    await _userService.createUserProfile(result.user!);

    return result;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  Stream<User?> authState() {
    return _auth.authStateChanges();
  }

  User? get currentUser => _auth.currentUser;
}