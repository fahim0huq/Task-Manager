import 'package:get/get.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';

class SetPasswordController extends GetxController {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> resetPassword({
    required String email,
    required String otp,
    required String password,
  }) async {
    bool isSuccess = false;

    _isLoading = true;
    update();

    final response = await NetworkCaller.postRequest(
      url: Urls.recoverResetPasswordUrl,
      body: {
        "email": email,
        "OTP": otp,
        "password": password,
      },
    );

    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;

      Get.offAllNamed(SignInScreen.name);
    } else {
      _errorMessage =
          response.errorMessage ?? "Failed to reset password";
    }

    _isLoading = false;
    update();

    return isSuccess;
  }
}
