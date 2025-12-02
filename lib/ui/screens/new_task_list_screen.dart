import 'package:flutter/material.dart';
import 'package:taskmanager/Data/models/task_model.dart';
import 'package:taskmanager/Data/models/task_status_count_model.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/ui/screens/add_new_task.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';
import 'package:taskmanager/ui/widgets/task_card.dart';
import 'package:taskmanager/ui/widgets/task_count_summary_card.dart';

class NewTaskListScreen extends StatefulWidget {
  const NewTaskListScreen({super.key});

  @override
  State<NewTaskListScreen> createState() => _NewTaskListScreenState();
}

class _NewTaskListScreenState extends State<NewTaskListScreen> {
  bool _getNewTasksInProgress = false;
  bool _getTaskStatusCountInProgress = false;

  List<TaskModel> _newTaskList = [];
  List<TaskStatusCountModel> _taskStatusCountList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getNewTaskList();
      _getTaskStatusCountList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            const SizedBox(height: 16),
            SizedBox(
              height: 100,
              child: Visibility(
                visible: !_getTaskStatusCountInProgress,
                replacement: const Center(child: CircularProgressIndicator()),
                child: ListView.separated(
                  itemCount: _taskStatusCountList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return TaskCountSummaryCard(
                      title: _taskStatusCountList[index].id ?? 'Unknown',
                      count: _taskStatusCountList[index].count ?? 0,
                    );
                  },
                  separatorBuilder: (context, index) =>
                  const SizedBox(width: 4),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Visibility(
                visible: !_getNewTasksInProgress,
                replacement:
                const Center(child: CircularProgressIndicator()),
                child: RefreshIndicator(
                  onRefresh: () async {
                    await _getNewTaskList();
                    await _getTaskStatusCountList();
                  },
                  child: _newTaskList.isEmpty
                      ? const Center(
                    child: Text(
                      'No new tasks found',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                      : ListView.builder(
                    itemCount: _newTaskList.length,
                    itemBuilder: (context, index) {
                      return task_card(
                        taskType: TaskType.tNew,
                        taskModel: _newTaskList[index],
                        onStatusUpdate: () {
                          _getNewTaskList();
                          _getTaskStatusCountList();
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onTapAddNewTaskButton,
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _getNewTaskList() async {
    _getNewTasksInProgress = true;
    if (mounted) setState(() {});

    final response =
    await NetworkCaller.getRequest(url: Urls.getNewTasksUrl);

    if (response.isSuccess) {
      final List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.body?['data'] ?? []) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _newTaskList = list;
    } else {
      if (mounted) {
        ShowSnackBar(context, response.errorMessage ?? 'Failed to load tasks');
      }
    }

    _getNewTasksInProgress = false;
    if (mounted) setState(() {});
  }

  Future<void> _getTaskStatusCountList() async {
    _getTaskStatusCountInProgress = true;
    if (mounted) setState(() {});

    final response =
    await NetworkCaller.getRequest(url: Urls.getTaskStatusCountUrl);

    if (response.isSuccess) {
      final List<TaskStatusCountModel> list = [];
      for (Map<String, dynamic> jsonData in response.body?['data'] ?? []) {
        list.add(TaskStatusCountModel.fromJson(jsonData));
      }
      _taskStatusCountList = list;
    } else {
      if (mounted) {
        ShowSnackBar(context, response.errorMessage ?? 'Failed to load counts');
      }
    }

    _getTaskStatusCountInProgress = false;
    if (mounted) setState(() {});
  }

  void _onTapAddNewTaskButton() async {
    final result = await Navigator.pushNamed(context, AddNewTask.name);
    if (result == true) {
      _getNewTaskList();
      _getTaskStatusCountList();
    }
  }
}
