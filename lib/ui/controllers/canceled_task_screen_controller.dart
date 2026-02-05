import 'package:get/get.dart';
import 'package:taskmanager/Data/models/task_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';

class CanceledTaskScreenController extends GetxController {
  bool _isLoading = false;
  String? _errorMessage;
  List<TaskModel> _canceledTaskList = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<TaskModel> get canceledTaskList => _canceledTaskList;

  Future<bool> getCanceledTaskList() async {
    bool isSuccess = false;

    _isLoading = true;
    update();

    final response =
    await NetworkCaller.getRequest(url: Urls.getCancelledTasksUrl);

    if (response.isSuccess) {
      isSuccess = true;

      List<TaskModel> list = [];

      for (Map<String, dynamic> jsonData in response.body?['data'] ?? []) {
        list.add(TaskModel.fromJson(jsonData));
      }

      _canceledTaskList = list;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
      _canceledTaskList = [];
    }

    _isLoading = false;
    update();

    return isSuccess;
  }
}
