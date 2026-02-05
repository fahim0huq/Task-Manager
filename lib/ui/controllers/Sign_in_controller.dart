import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:taskmanager/Data/models/user_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/controllers/auth_controllers.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';

class SignInController extends GetxController {
  bool _InProgress = false;
  String? _errormessage;
  bool get inProgress =>_InProgress;
  String? get errormessage=>_errormessage;
  Future<bool> signIn(String email, String password) async {
    bool isSuccess = false;
    _InProgress = true;
    update();

    final Map<String, String> requestBody = {
      "email": email,
      "password": password,
    };

    final response = await NetworkCaller.postRequest(
      url: Urls.SignInUrl,
      body: requestBody,
    );

    if (response.isSuccess) {
      final userModel = UserModel.fromJson(response.body!['data']);
      final token = response.body!['token'] as String;

      await AuthController.saveUserData(userModel, token);

      isSuccess = true;
      _errormessage = null;
    } else {
      _errormessage = response.errorMessage!;
    }
    _InProgress = false;
    update();
    return isSuccess;
  }
}
