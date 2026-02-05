import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/progress_task_screen_controller.dart';
import 'package:taskmanager/ui/widgets/task_card.dart';

class ProgressTaskListScreen extends StatefulWidget {
  const ProgressTaskListScreen({super.key});

  @override
  State<ProgressTaskListScreen> createState() =>
      _ProgressTaskListScreenState();
}

class _ProgressTaskListScreenState extends State<ProgressTaskListScreen> {
  final ProgressTaskScreenController _controller =
  Get.put(ProgressTaskScreenController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.getProgressTaskList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: GetBuilder<ProgressTaskScreenController>(
          builder: (controller) {
            if (controller.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.progressTaskList.isEmpty) {
              return const Center(
                child: Text(
                  'No progress tasks found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              );
            }

            return ListView.builder(
              itemCount: controller.progressTaskList.length,
              itemBuilder: (context, index) {
                return task_card(
                  taskType: TaskType.progress,
                  taskModel: controller.progressTaskList[index],
                  onStatusUpdate: controller.getProgressTaskList,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
