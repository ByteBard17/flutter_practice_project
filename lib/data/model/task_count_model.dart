import 'dart:convert';

import 'package:flutter_project/data/model/task_model.dart';

class TaskCountModel {
  final String id;
  final int sum;

  TaskCountModel({required this.id, required this.sum});

  factory TaskCountModel.fromJson(Map<String, dynamic> jsonData) {
    return TaskCountModel(
      id: jsonData['_id'], 
      sum: jsonData['sum']);
  }
}
