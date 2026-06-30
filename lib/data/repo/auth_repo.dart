import 'package:firebase_auth/firebase_auth.dart';

import '../../core/services/auth_service.dart';
import '../../core/services/firestore_service.dart';

class AuthRepository {
  final AuthService _authService = AuthService.instance;
  final FirestoreService _firestoreService = FirestoreService.instance;

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _authService.login(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    UserCredential credential = await _authService.register(
      email: email,
      password: password,
    );

    await _firestoreService.users.doc(credential.user!.uid).set({
      "uid": credential.user!.uid,
      "name": name,
      "email": email,
      "role": "admin",
      "createdAt": DateTime.now(),
    });

    return credential;
  }

  Future<void> logout() async {
    await _authService.logout();
  }

  Future<void> forgotPassword(String email) async {
    await _authService.resetPassword(email);
  }

  User? get currentUser => _authService.currentUser;

  Stream<User?> get authState => _authService.authState;
}