import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/add_task_screen.dart';
import 'package:flutter_project/widgets/task_card.dart';

class NewTaskListScreen extends StatefulWidget {
  const NewTaskListScreen({super.key});
  static String name = '/new-task-list-screen';
  @override
  State<NewTaskListScreen> createState() => _NewTaskListScreenState();
}

class _NewTaskListScreenState extends State<NewTaskListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamedAndRemoveUntil(context, AddTaskScreen.name,(predicate)=>false);
        },
        child: Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 8,
          children: [
            SizedBox(), 
            TaskSummeryList(), 
            ListView.builder(
              itemCount: 20,
              primary: false,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: ((context, index) =>  TaskCard(text: 'New',color: Colors.green,))
  )
            
            ],
        ),
      ),
    );
  }
}

Widget TaskSummeryList() {
    return SizedBox(
      height: 70,
      child: ListView.builder(
       
        scrollDirection: Axis.horizontal,
        itemCount: 20,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.only(left: 8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  Text('12', style: TextTheme.of(context).titleMedium),
                  Text('New', style: TextTheme.of(context).labelSmall),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
