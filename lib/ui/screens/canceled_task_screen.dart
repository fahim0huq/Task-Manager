import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/canceled_task_screen_controller.dart';
import 'package:taskmanager/ui/widgets/task_card.dart';

class CanceledTaskListScreen extends StatefulWidget {
  const CanceledTaskListScreen({super.key});

  @override
  State<CanceledTaskListScreen> createState() =>
      _CanceledTaskListScreenState();
}

class _CanceledTaskListScreenState extends State<CanceledTaskListScreen> {
  final CanceledTaskScreenController _controller =
  Get.put(CanceledTaskScreenController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.getCanceledTaskList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: GetBuilder<CanceledTaskScreenController>(
          builder: (controller) {
            if (controller.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.canceledTaskList.isEmpty) {
              return const Center(
                child: Text(
                  'No canceled tasks found',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: controller.getCanceledTaskList,
              child: ListView.builder(
                itemCount: controller.canceledTaskList.length,
                itemBuilder: (context, index) {
                  return task_card(
                    taskType: TaskType.cancelled,
                    taskModel: controller.canceledTaskList[index],
                    onStatusUpdate: controller.getCanceledTaskList,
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
