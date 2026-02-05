import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/completed_task_screen_controller.dart';
import 'package:taskmanager/ui/widgets/task_card.dart';

class CompletedTaskListScreen extends StatefulWidget {
  const CompletedTaskListScreen({super.key});

  @override
  State<CompletedTaskListScreen> createState() =>
      _CompletedTaskListScreenState();
}

class _CompletedTaskListScreenState extends State<CompletedTaskListScreen> {
  final CompletedTaskScreenController _Controller =
  Get.put(CompletedTaskScreenController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _Controller.getCompletedTaskList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: GetBuilder<CompletedTaskScreenController>(
          builder: (controller) {
            if (controller.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.completedTaskList.isEmpty) {
              return const Center(
                child: Text(
                  'No completed tasks found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: controller.getCompletedTaskList,
              child: ListView.builder(
                itemCount: controller.completedTaskList.length,
                itemBuilder: (context, index) {
                  return task_card(
                    taskType: TaskType.completed,
                    taskModel: controller.completedTaskList[index],
                    onStatusUpdate: controller.getCompletedTaskList,
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
