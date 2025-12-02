import 'package:flutter/material.dart';
import 'package:taskmanager/Data/service/network_caller.dart';
import 'package:taskmanager/Data/urls.dart';
import 'package:taskmanager/ui/widgets/snackbar_msg.dart';
import 'package:taskmanager/ui/widgets/task_card.dart';
import 'package:taskmanager/ui/widgets/app-bar.dart';

class AddNewTask extends StatefulWidget {
  const AddNewTask({super.key});

  static const String name = 'Add-New-task';

  @override
  State<AddNewTask> createState() => _AddNewTaskState();
}

class _AddNewTaskState extends State<AddNewTask> {
  final TextEditingController _subjecteditingcontroller = TextEditingController();
  final TextEditingController _descriptioneditingcontroller = TextEditingController();
  bool addNewTaskProgress = false;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    _subjecteditingcontroller.dispose();
    _descriptioneditingcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_Appbar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formkey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    "Add New Task",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _subjecteditingcontroller,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      hintText: 'Subject',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a subject';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _descriptioneditingcontroller,
                    keyboardType: TextInputType.multiline,
                    minLines: 7,
                    maxLines: null,
                    decoration: const InputDecoration(
                      hintText: 'Description',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a description';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  Visibility(
                    visible: !addNewTaskProgress,
                    replacement: const Center(child: CircularProgressIndicator()),
                    child: ElevatedButton(
                      onPressed: _OnTapAddButton,
                      child: const Icon(
                        Icons.arrow_circle_right_outlined,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _addnewTask() async {
    setState(() => addNewTaskProgress = true);

    final Map<String, String> requestBody = {
      "title": _subjecteditingcontroller.text.trim(),
      "description": _descriptioneditingcontroller.text.trim(),
      "status": "New",
    };

    final response = await NetworkCaller.postRequest(
      url: Urls.CreateNewTaskUrl,
      body: requestBody,
    );

    setState(() => addNewTaskProgress = false);

    if (response.isSuccess) {
      _subjecteditingcontroller.clear();
      _descriptioneditingcontroller.clear();
      ShowSnackBar(context, "New Task Added Successfully");

      Navigator.pop(context, true);
    } else {
      ShowSnackBar(context, response.errorMessage ?? "Failed to add task");
    }
  }

  void _OnTapAddButton() {
    if (_formkey.currentState!.validate()) {
      _addnewTask();
    }
  }
}
