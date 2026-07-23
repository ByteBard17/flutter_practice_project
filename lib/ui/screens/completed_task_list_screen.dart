import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/new_task_list_screen.dart';
import 'package:flutter_project/widgets/task_card.dart';

class CompletedTaskListScreen extends StatefulWidget {
  const CompletedTaskListScreen({super.key});

  @override
  State<CompletedTaskListScreen> createState() => _CompletedTaskListScreenState();
}

class _CompletedTaskListScreenState extends State<CompletedTaskListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SingleChildScrollView(
        child: Column(
          spacing: 8,
          children: [
            SizedBox(), 
            // ListView.builder(
            //   itemCount: 20,
            //   primary: false,
            //   physics: NeverScrollableScrollPhysics(),
            //   shrinkWrap: true,
            //   itemBuilder: ((context, index) =>  TaskCard(color: Colors.orange,text: 'Completed', taskmodel: null,))
            //    )
            
            ],
        ),
      ),
    );
  }
}
