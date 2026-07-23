import 'dart:convert';

class Urls{
  static String _baseUrl='https://task-manager-api.ostad.live/api/v1';
  static String registrationurl='$_baseUrl/Registration';
  static String signinurl='$_baseUrl/Login';
  static String createnewtaskurl='$_baseUrl/CreateTask';
  static String getNewTaskurl='$_baseUrl/listTaskByStatus/New';
  static String getTaskCounturl='$_baseUrl/taskStatusCount';
}