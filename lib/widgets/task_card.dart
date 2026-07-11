
  import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final Color? color;
  final String? text;
  const TaskCard({super.key,required this.color,required this.text});

  @override
  Widget build(BuildContext context) {
    
        return Card(
          color: Colors.white,
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          elevation: 0,
          child: ListTile(
            title: Text('Title of the Task'),
            subtitle: Column(
              spacing: 3,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Description of the task'),
                Text('12.2.2025'),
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

