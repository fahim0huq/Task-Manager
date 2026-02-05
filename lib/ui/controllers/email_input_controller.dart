import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/screens/pin_verify.dart';

class EmailInputController extends GetxController {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> sendRecoveryEmail(String email) async {
    bool isSuccess = false;

    _isLoading = true;
    update();

    final response = await NetworkCaller.getRequest(
      url: Urls.recoverVerifyEmailUrl(email),
    );

    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;

      Get.toNamed(
        PinVerify.name,
        arguments: email,
      );
    } else {
      _errorMessage =
          response.errorMessage ?? "Failed to send verification code";
    }

    _isLoading = false;
    update();

    return isSuccess;
  }
}
