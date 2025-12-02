import 'package:flutter/material.dart';
import 'package:taskmanager/Data/models/task_model.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';

enum TaskType { tNew, progress, completed, cancelled }

class task_card extends StatefulWidget {
  const task_card({
    super.key,
    required this.taskType,
    required this.taskModel,
    required this.onStatusUpdate,
  });

  final TaskType taskType;
  final TaskModel taskModel;
  final VoidCallback onStatusUpdate;

  @override
  State<task_card> createState() => _task_cardState();
}

class _task_cardState extends State<task_card> {
  bool _updateTaskStatusInProgress = false;
  bool _deleteInProgress = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.taskModel.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              widget.taskModel.description,
              style: const TextStyle(color: Colors.black54),
            ),
            Text('Date: ${widget.taskModel.createdDate}'),
            const SizedBox(height: 8),
            Row(
              children: [
                Chip(
                  label: Text(
                    _getTaskTypeName(),
                    style: const TextStyle(color: Colors.white),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  backgroundColor: _getTaskChipColor(),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide.none,
                  ),
                ),
                const Spacer(),
                Visibility(
                  visible: !_deleteInProgress,
                  replacement: const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2)),
                  child: IconButton(
                    onPressed: _deleteTask,
                    icon: const Icon(Icons.delete),
                  ),
                ),
                Visibility(
                  visible: !_updateTaskStatusInProgress,
                  replacement: const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2)),
                  child: IconButton(
                    onPressed: _showEditTaskStatusDialog,
                    icon: const Icon(Icons.edit),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getTaskChipColor() {
    switch (widget.taskType) {
      case TaskType.tNew:
        return Colors.blue;
      case TaskType.progress:
        return Colors.purple;
      case TaskType.completed:
        return Colors.green;
      case TaskType.cancelled:
        return Colors.red;
    }
  }

  String _getTaskTypeName() {
    switch (widget.taskType) {
      case TaskType.tNew:
        return 'New';
      case TaskType.progress:
        return 'Progress';
      case TaskType.completed:
        return 'Completed';
      case TaskType.cancelled:
        return 'Cancelled';
    }
  }

  void _showEditTaskStatusDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Change Status'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildStatusTile('New', TaskType.tNew),
                _buildStatusTile('In Progress', TaskType.progress),
                _buildStatusTile('Completed', TaskType.completed),
                _buildStatusTile('Cancelled', TaskType.cancelled),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusTile(String title, TaskType type) {
    return ListTile(
      title: Text(title),
      trailing: widget.taskType == type ? const Icon(Icons.check) : null,
      onTap: () {
        if (widget.taskType != type) {
          _updateTaskStatus(title);
        }
      },
    );
  }

  Future<void> _updateTaskStatus(String status) async {
    Navigator.pop(context);
    _updateTaskStatusInProgress = true;
    if (mounted) setState(() {});

    NetworkResponse response = await NetworkCaller.getRequest(
      url: Urls.updateTaskStatusUrl(widget.taskModel.id, status),
    );

    _updateTaskStatusInProgress = false;
    if (mounted) setState(() {});

    if (response.isSuccess) {
      widget.onStatusUpdate();
    } else {
      if (mounted) {
        ShowSnackBar(context, response.errorMessage ?? 'Failed to update');
      }
    }
  }

  Future<void> _deleteTask() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    _deleteInProgress = true;
    if (mounted) setState(() {});

    NetworkResponse response = await NetworkCaller.getRequest(
      url: Urls.deleteTaskUrl(widget.taskModel.id),
    );

    _deleteInProgress = false;
    if (mounted) setState(() {});

    if (response.isSuccess) {
      ShowSnackBar(context, 'Task deleted successfully');
      widget.onStatusUpdate(); // Refresh the parent task list
    } else {
      ShowSnackBar(context, response.errorMessage ?? 'Failed to delete task');
    }
  }
}
