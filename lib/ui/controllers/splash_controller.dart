import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/auth_controllers.dart';
import 'package:taskmanager/ui/screens/bottom_nav_bar.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _moveNext();
  }

  Future<void> _moveNext() async {
    await Future.delayed(const Duration(seconds: 2));

    final isLoggedIn = await AuthController.isUserLoggedIn();

    if (isLoggedIn) {
      Get.offAllNamed(BottomNavBar.name);
    } else {
      Get.offAllNamed(SignInScreen.name);
    }
  }
}
