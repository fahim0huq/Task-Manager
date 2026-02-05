import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/new_task_screen_controller.dart';
import 'package:taskmanager/ui/screens/add_new_task.dart';
import 'package:taskmanager/ui/widgets/task_card.dart';
import 'package:taskmanager/ui/widgets/task_count_summary_card.dart';

class NewTaskListScreen extends StatefulWidget {
  const NewTaskListScreen({super.key});

  @override
  State<NewTaskListScreen> createState() => _NewTaskListScreenState();
}

class _NewTaskListScreenState extends State<NewTaskListScreen> {
  final NewTaskScreenController _controller =
  Get.put(NewTaskScreenController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.loadAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: GetBuilder<NewTaskScreenController>(
          builder: (controller) {
            return Column(
              children: [
                const SizedBox(height: 16),

                /// Status Count
                SizedBox(
                  height: 100,
                  child: controller.isCountLoading
                      ? const Center(child: CircularProgressIndicator())
                      : ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount:
                    controller.taskStatusCountList.length,
                    itemBuilder: (context, index) {
                      final item =
                      controller.taskStatusCountList[index];
                      return TaskCountSummaryCard(
                        title: item.id ?? 'Unknown',
                        count: item.count ?? 0,
                      );
                    },
                    separatorBuilder: (_, __) =>
                    const SizedBox(width: 4),
                  ),
                ),

                const SizedBox(height: 8),

                /// Task List
                Expanded(
                  child: controller.isTaskLoading
                      ? const Center(
                    child: CircularProgressIndicator(),
                  )
                      : RefreshIndicator(
                    onRefresh: controller.loadAll,
                    child: controller.newTaskList.isEmpty
                        ? const Center(
                      child: Text(
                        'No new tasks found',
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey),
                      ),
                    )
                        : ListView.builder(
                      itemCount:
                      controller.newTaskList.length,
                      itemBuilder: (context, index) {
                        return task_card(
                          taskType: TaskType.tNew,
                          taskModel:
                          controller.newTaskList[index],
                          onStatusUpdate:
                          controller.loadAll,
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Get.toNamed(AddNewTask.name);
          if (result == true) {
            _controller.loadAll();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
