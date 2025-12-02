import 'package:flutter/material.dart';
import 'package:taskmanager/ui/widgets/task_card.dart';
import 'package:taskmanager/Data/models/task_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';

class CanceledTaskListScreen extends StatefulWidget {
  const CanceledTaskListScreen({super.key});

  @override
  State<CanceledTaskListScreen> createState() =>
      _CanceledTaskListScreenState();
}

class _CanceledTaskListScreenState extends State<CanceledTaskListScreen> {
  bool _isLoading = false;
  List<TaskModel> _canceledTaskList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getCanceledTaskList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _canceledTaskList.isEmpty
            ? const Center(
          child: Text(
            'No canceled tasks found',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        )
            : RefreshIndicator(
          onRefresh: _getCanceledTaskList,
          child: ListView.builder(
            itemCount: _canceledTaskList.length,
            itemBuilder: (context, index) {
              return task_card(
                taskType: TaskType.cancelled,
                taskModel: _canceledTaskList[index],
                onStatusUpdate: _getCanceledTaskList,
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _getCanceledTaskList() async {
    _isLoading = true;
    if (mounted) setState(() {});

    final response =
    await NetworkCaller.getRequest(url: Urls.getCancelledTasksUrl);

    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.body?['data'] ?? []) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _canceledTaskList = list;
    } else {
      if (mounted) {
        ShowSnackBar(
            context, response.errorMessage ?? 'Failed to load canceled tasks');
      }
    }

    _isLoading = false;
    if (mounted) setState(() {});
  }
}
