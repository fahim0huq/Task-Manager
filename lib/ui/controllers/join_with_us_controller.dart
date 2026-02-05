import 'package:get/get.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';

class JoinWithUsController extends GetxController {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> signUp(Map<String, String> body) async {
    bool isSuccess = false;

    _isLoading = true;
    update();

    final response =
    await NetworkCaller.postRequest(url: Urls.RegistrationUrl, body: body);

    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }

    _isLoading = false;
    update();

    return isSuccess;
  }
}
