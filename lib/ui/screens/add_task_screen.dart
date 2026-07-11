import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/main_bottom_nav_holder_screen.dart';
import 'package:flutter_project/ui/screens/new_task_list_screen.dart';
import 'package:flutter_project/widgets/tm_appbar.dart';
class AddTaskScreen extends StatelessWidget {
  static String name='/add_task_screen';
  const AddTaskScreen({super.key});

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
              SizedBox(height: 56,),
              Text(
                'Add New Task',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              
              SizedBox(height: 10,),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Subject',
                ),
              ),
              TextFormField(
                maxLines: 6,
                minLines: 4,
                decoration: InputDecoration(
                  hintText: 'Description',
                  contentPadding: EdgeInsets.all(8)
                ),
              ),
              SizedBox(height: 59,),
              Center(
                child: FilledButton(
                  onPressed: (){
                    Navigator.pushReplacementNamed(context, MainBottomNavHolderScreen.name);
                  },
                 child: Text('Create Task')),
              ),
              SizedBox(height: 20,),
             
            ],
          ),
      ),
    );
  }
}