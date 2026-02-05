import 'package:get/get.dart';
import 'package:taskmanager/Data/models/task_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';

class CompletedTaskScreenController extends GetxController {
  bool _isLoading = false;
  String? _errorMessage;
  List<TaskModel> _completedTaskList = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<TaskModel> get completedTaskList => _completedTaskList;

  Future<bool> getCompletedTaskList() async {
    bool isSuccess = false;

    _isLoading = true;
    update();

    final response =
    await NetworkCaller.getRequest(url: Urls.getCompletedTasksUrl);

    if (response.isSuccess) {
      isSuccess = true;

      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.body?['data'] ?? []) {
        list.add(TaskModel.fromJson(jsonData));
      }

      _completedTaskList = list;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
      _completedTaskList = [];
    }

    _isLoading = false;
    update();

    return isSuccess;
  }
}
