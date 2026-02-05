import 'package:get/get.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';

class AddNewTaskController extends GetxController {
  bool _inProgress = false;
  String? _errorMessage;
  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  Future<bool> addnewTask(String subject, String description) async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    final Map<String, String> requestBody = {
      "title": subject,
      "description": description,
      "status": "New",
    };

    final response = await NetworkCaller.postRequest(
      url: Urls.CreateNewTaskUrl,
      body: requestBody,
    );
    _inProgress = false;
    update();

    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }
    _inProgress = false;
    update();
    return isSuccess;
  }
}
