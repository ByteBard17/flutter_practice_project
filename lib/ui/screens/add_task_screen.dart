import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/main_bottom_nav_holder_screen.dart';
import 'package:flutter_project/widgets/tm_appbar.dart';

class AddTaskScreen extends StatefulWidget {
  static String name = '/add_task_screen';

  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_Appbar(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            const SizedBox(height: 56),

            Text(
              'Add New Task',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 10),

            TextFormField(
              decoration: const InputDecoration(
                hintText: 'Subject',
              ),
            ),

            TextFormField(
              minLines: 4,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: 'Description',
                contentPadding: EdgeInsets.all(8),
              ),
            ),

            const SizedBox(height: 59),

            Center(
              child: FilledButton(
                onPressed: _createTaskButton,
                child: const Text('Create Task'),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _createTaskButton() {
    Navigator.pushReplacementNamed(
      context,
      MainBottomNavHolderScreen.name,
    );
  }
}