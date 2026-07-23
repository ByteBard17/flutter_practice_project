import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/new_task_list_screen.dart';
import 'package:flutter_project/widgets/task_card.dart';

class CancelledTaskListScreen extends StatefulWidget {
  const CancelledTaskListScreen({super.key});

  @override
  State<CancelledTaskListScreen> createState() => _CancelledTaskListScreenState();
}

class _CancelledTaskListScreenState extends State<CancelledTaskListScreen> {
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
            //   itemBuilder: ((context, index) =>  TaskCard(color: Colors.red,text: 'Cancelled', taskmodel: null,))
            //    )
            
            ],
        ),
      ),
    );
  }
}
