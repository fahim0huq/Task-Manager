import 'dart:convert';
import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:taskmanager/Data/models/user_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/controllers/auth_controllers.dart';

class UpdateProfileController extends GetxController {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> updateProfile({
    required String email,
    required String firstName,
    required String lastName,
    required String mobile,
    String? password,
    Uint8List? imageBytes,
  }) async {
    bool isSuccess = false;

    _isLoading = true;
    update();

    Map<String, String> body = {
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "mobile": mobile,
    };

    if (password != null && password.isNotEmpty) {
      body['password'] = password;
    }

    if (imageBytes != null) {
      body['photo'] = base64Encode(imageBytes);
    }

    final response =
    await NetworkCaller.postRequest(url: Urls.updateProfileUrl, body: body);

    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;

      final updatedUser = UserModel(
        id: AuthController.usermodel!.id,
        email: email,
        firstName: firstName,
        lastName: lastName,
        mobile: mobile,
        photo: imageBytes == null
            ? AuthController.usermodel?.photo
            : base64Encode(imageBytes),
      );

      await AuthController.updateUserData(updatedUser);
    } else {
      _errorMessage = response.errorMessage;
    }

    _isLoading = false;
    update();

    return isSuccess;
  }
}
