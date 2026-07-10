import 'package:firebase_auth/firebase_auth.dart';
import '../../core/models/user_model.dart';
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
    required String boutiqueName,
    required String ownerName,
    required String email,
    required String phone,
    required String city,
    required String address,
    String? gst,
    required String password,
  }) async {
    UserCredential credential = await _authService.register(
      email: email,
      password: password,
    );

    final user = UserModel(
      uid: credential.user!.uid,
      boutiqueName: boutiqueName,
      ownerName: ownerName,
      email: email,
      phone: phone,
      city: city,
      address: address,
      gst: gst,
      role: 'admin',
      createdAt: DateTime.now(),
    );

    await _firestoreService.users.doc(credential.user!.uid).set(user.toMap());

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