import 'package:get/get.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/screens/set_password.dart';

class PinVerifyController extends GetxController {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> verifyOtp(String email, String otp) async {
    bool isSuccess = false;

    _isLoading = true;
    update();

    final response = await NetworkCaller.getRequest(
      url: Urls.recoverVerifyOtpUrl(email, otp),
    );

    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;

      Get.toNamed(
        SetPassword.name,
        arguments: {
          'email': email,
          'otp': otp,
        },
      );
    } else {
      _errorMessage =
          response.errorMessage ?? "Invalid OTP. Please try again.";
    }

    _isLoading = false;
    update();

    return isSuccess;
  }
}
