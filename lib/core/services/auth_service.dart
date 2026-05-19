import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../config/app_routes.dart';

class AuthService extends GetxService {
  final FirebaseAuth auth = FirebaseAuth.instance;

  final user = Rxn<User>();

  @override
  void onInit() {
    user.bindStream(auth.authStateChanges());

    ever(user, (u) {
      if (u == null) {
        Get.offAllNamed(AppRoutes.login);
      } else {
        Get.offAllNamed(AppRoutes.dashboard);
      }
    });

    super.onInit();
  }

  Future<String?> login(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);

      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> logout() async {
    await auth.signOut();
  }
}
