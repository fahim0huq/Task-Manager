import 'package:flutter/material.dart';
import 'package:taskmanager/ui/widgets/task_card.dart';
import 'package:taskmanager/Data/models/task_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';

class CompletedTaskListScreen extends StatefulWidget {
  const CompletedTaskListScreen({super.key});

  @override
  State<CompletedTaskListScreen> createState() =>
      _CompletedTaskListScreenState();
}

class _CompletedTaskListScreenState extends State<CompletedTaskListScreen> {
  bool _isLoading = false;
  List<TaskModel> _completedTaskList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getCompletedTaskList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _completedTaskList.isEmpty
            ? const Center(
          child: Text(
            'No completed tasks found',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        )
            : RefreshIndicator(
          onRefresh: _getCompletedTaskList,
          child: ListView.builder(
            itemCount: _completedTaskList.length,
            itemBuilder: (context, index) {
              return task_card(
                taskType: TaskType.completed,
                taskModel: _completedTaskList[index],
                onStatusUpdate: _getCompletedTaskList,
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _getCompletedTaskList() async {
    _isLoading = true;
    if (mounted) setState(() {});

    final response =
    await NetworkCaller.getRequest(url: Urls.getCompletedTasksUrl);

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.body?['data'] ?? []) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _completedTaskList = list;
    } else {
      if (mounted) {
        ShowSnackBar(
            context, response.errorMessage ?? 'Failed to load completed tasks');
      }
    }

    _isLoading = false;
    if (mounted) setState(() {});
  }
}
