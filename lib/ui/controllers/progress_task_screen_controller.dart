import 'package:get/get.dart';
import 'package:taskmanager/Data/models/task_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';

class ProgressTaskScreenController extends GetxController {
  bool _isLoading = false;
  String? _errorMessage;
  List<TaskModel> _progressTaskList = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<TaskModel> get progressTaskList => _progressTaskList;

  Future<void> getProgressTaskList() async {
    _isLoading = true;
    update();

    final response =
    await NetworkCaller.getRequest(url: Urls.getProgressTasksUrl);

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> json in response.body?['data'] ?? []) {
        list.add(TaskModel.fromJson(json));
      }

      _progressTaskList = list;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
      _progressTaskList = [];
    }

    _isLoading = false;
    update();
  }
}
