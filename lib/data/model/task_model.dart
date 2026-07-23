import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class TaskModel {
  final String id;
  final String title;
  final String description;
  final String status;
  final String email;
  final String createdDate;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.email,
    required this.createdDate,
  });
factory TaskModel.fromJson(Map<String,dynamic> jsonData){
  return TaskModel(
    id: jsonData['_id'],
     title: jsonData['title'], 
     description: jsonData['description'], 
     status: jsonData['status'], 
     email: jsonData['email'], 
     createdDate: DateFormat().format(DateTime.parse(jsonData['createdDate'])));
}
}


// "_id": "6a60acbdff4a028057e6e709",
//             "title": "",
//             "description": "",
//             "status": "New",
//             "email": "sazidraihan3@gmail.com",
//             "createdDate": "2026-07-21T11:40:09.924Z"
