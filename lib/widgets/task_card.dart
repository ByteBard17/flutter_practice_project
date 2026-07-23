
  import 'package:flutter/material.dart';
import 'package:flutter_project/data/model/task_model.dart';

class TaskCard extends StatelessWidget {
  final Color? color;
  final String? text;
  const TaskCard({super.key,required this.color,required this.text, required this.taskmodel,});
  final TaskModel taskmodel;
  @override
  Widget build(BuildContext context) {
    
        return Card(
          color: Colors.white,
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          elevation: 0,
          child: ListTile(
            title: Text(taskmodel.title),
            subtitle: Column(
              spacing: 3,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(taskmodel.description),
                Text(taskmodel.createdDate),
                SizedBox(height: 6),
                Row(
                  children: [
                    Chip(
                      labelPadding: EdgeInsets.symmetric(
                        vertical: 1,
                        horizontal: 10,
                      ),
                      label: Text(text??'', style: TextStyle(color: Colors.white)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(23),
                      ),
                      backgroundColor:color,
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.edit, color: Colors.blueGrey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }
    
  }

