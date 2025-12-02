import 'package:flutter/material.dart';
import 'package:taskmanager/Data/models/task_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';
import 'package:taskmanager/ui/widgets/task_card.dart';

class ProgressTaskListScreen extends StatefulWidget {
  const ProgressTaskListScreen({super.key});

  @override
  State<ProgressTaskListScreen> createState() => _ProgressTaskListScreenState();
}

class _ProgressTaskListScreenState extends State<ProgressTaskListScreen> {
  bool _getProgressTasksInProgress = false;
  List<TaskModel> _progressTaskList = [];

  @override
  void initState() {
    super.initState();
    _getProgressTaskList(); // Fetch tasks when screen loads
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            if (_getProgressTasksInProgress)
              const Center(
                child: CircularProgressIndicator(),
              )
            else if (_progressTaskList.isEmpty)
              const Center(
                child: Text(
                  'No progress tasks found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _progressTaskList.length,
                  itemBuilder: (context, index) {
                    return task_card(
                      taskType: TaskType.progress,
                      taskModel: _progressTaskList[index],
                      onStatusUpdate: () {
                        _getProgressTaskList();
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _getProgressTaskList() async {
    _getProgressTasksInProgress = true;
    setState(() {});

    final NetworkResponse response =
    await NetworkCaller.getRequest(url: Urls.getProgressTasksUrl);

    if (response.isSuccess && response.body?['data'] != null) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.body!['data']) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _progressTaskList = list;
    } else {
      ShowSnackBar(context, response.errorMessage ?? "Failed to load tasks");
    }

    _getProgressTasksInProgress = false;
    setState(() {});
  }
}
