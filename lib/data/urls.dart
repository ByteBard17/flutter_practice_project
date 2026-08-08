import 'dart:convert';

class Urls{
  static String _baseUrl='https://task-manager-api.ostad.live/api/v1';
  static String registrationurl='$_baseUrl/Registration';
  static String signinurl='$_baseUrl/Login';
  static String createnewtaskurl='$_baseUrl/CreateTask';
  static String getNewTaskurl='$_baseUrl/listTaskByStatus/New';
  static String getProgressTaskurl='$_baseUrl/listTaskByStatus/Progress';
  static String getCompletedTaskurl='$_baseUrl/listTaskByStatus/Completed';
  static String getCancelledTaskurl='$_baseUrl/listTaskByStatus/Cancelled';
  static String getTaskCounturl='$_baseUrl/taskStatusCount';
  static String changeTaskStatus(String taskId,String status)=>'$_baseUrl/updateTaskStatus/$taskId/$status'; 
  static String deletetask(String taskid)=>'$_baseUrl/deleteTask/$taskid';

}