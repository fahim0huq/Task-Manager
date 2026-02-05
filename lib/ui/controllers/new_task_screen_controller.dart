import 'package:get/get.dart';
import 'package:taskmanager/Data/models/task_model.dart';
import 'package:taskmanager/Data/models/task_status_count_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';

class NewTaskScreenController extends GetxController {
  bool _isTaskLoading = false;
  bool _isCountLoading = false;

  String? _errorMessage;

  List<TaskModel> _newTaskList = [];
  List<TaskStatusCountModel> _taskStatusCountList = [];

  bool get isTaskLoading => _isTaskLoading;
  bool get isCountLoading => _isCountLoading;
  String? get errorMessage => _errorMessage;
  List<TaskModel> get newTaskList => _newTaskList;
  List<TaskStatusCountModel> get taskStatusCountList => _taskStatusCountList;

  Future<void> loadAll() async {
    await Future.wait([
      getNewTaskList(),
      getTaskStatusCountList(),
    ]);
  }

  Future<void> getNewTaskList() async {
    _isTaskLoading = true;
    update();

    final response =
    await NetworkCaller.getRequest(url: Urls.getNewTasksUrl);

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> json in response.body?['data'] ?? []) {
        list.add(TaskModel.fromJson(json));
      }
      _newTaskList = list;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
      _newTaskList = [];
    }

    _isTaskLoading = false;
    update();
  }

  Future<void> getTaskStatusCountList() async {
    _isCountLoading = true;
    update();

    final response =
    await NetworkCaller.getRequest(url: Urls.getTaskStatusCountUrl);

    if (response.isSuccess) {
      List<TaskStatusCountModel> list = [];
      for (Map<String, dynamic> json in response.body?['data'] ?? []) {
        list.add(TaskStatusCountModel.fromJson(json));
      }
      _taskStatusCountList = list;
    } else {
      _errorMessage = response.errorMessage;
      _taskStatusCountList = [];
    }

    _isCountLoading = false;
    update();
  }
}
