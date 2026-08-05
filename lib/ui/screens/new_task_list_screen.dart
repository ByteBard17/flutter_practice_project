import 'package:flutter/material.dart';
import 'package:flutter_project/data/model/task_count_model.dart';
import 'package:flutter_project/data/model/task_model.dart';
import 'package:flutter_project/data/service/network_caller.dart';
import 'package:flutter_project/data/urls.dart';
import 'package:flutter_project/ui/screens/add_task_screen.dart';
import 'package:flutter_project/widgets/snackbar.dart';
import 'package:flutter_project/widgets/task_card.dart';

class NewTaskListScreen extends StatefulWidget {
  const NewTaskListScreen({super.key});
  static String name = '/new-task-list-screen';
  @override
  State<NewTaskListScreen> createState() => _NewTaskListScreenState();
}

class _NewTaskListScreenState extends State<NewTaskListScreen> {
  bool _getNewTaskListInProgress = false;
  bool _getTaskCountListInProgress = false;
  List<TaskModel> _newTaskList = [];
  List<TaskCountModel> _taskCountlist=[];

  @override
  void initState() {
    _getNewTaskList();
    _getTaskCountList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AddTaskScreen.name).then((_){
            _getNewTaskList();
            _getTaskCountList();
          });
        },
        child: Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 8,
          children: [
            SizedBox(),
            TaskSummeryList(),
            Visibility(
              visible: _getNewTaskListInProgress == false,
              replacement: Center(child: CircularProgressIndicator()),
              child: ListView.builder(
                itemCount: _newTaskList.length,
                primary: false,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: ((context, index) => TaskCard(
                  text: _newTaskList[index].status,
                  color: Colors.green,
                  taskmodel: _newTaskList[index],
                  refreshlist: (){
                      _getNewTaskList();
                      _getTaskCountList();
                  },
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _getNewTaskList() async {
    _getNewTaskListInProgress = true;
    setState(() {});
    NetworkResponse response = await NetworkCaller.getResponse(
      Urls.getNewTaskurl,
    );
    if (response.isSuccess) {
      List<TaskModel>? list = [];
      for (Map<String, dynamic> item in response.body['data']) {
        list.add(TaskModel.fromJson(item));
      }
      _newTaskList = list;
    } else {
      showsnackbar(context, response.errorMessage);
    }
    _getNewTaskListInProgress = false;
    setState(() {});
  }

  Future<void> _getTaskCountList() async {
    _getTaskCountListInProgress = true;
    setState(() {});
    NetworkResponse response = await NetworkCaller.getResponse(
      Urls.getTaskCounturl,
    );
    if (response.isSuccess) {
      List<TaskCountModel> list=[];
      for(Map<String,dynamic> item in response.body['data']){
        list.add(TaskCountModel.fromJson(item));
      }
      _taskCountlist=list;

    } else {}
    _getTaskCountListInProgress = false;
    setState(() {});
  }


Widget TaskSummeryList() {
  return SizedBox(
    height: 70,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: _taskCountlist.length,
      itemBuilder: (context, index) {
        return Card(
          margin: EdgeInsets.only(left: 8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                Text(_taskCountlist[index].id.toString(), style: TextTheme.of(context).titleMedium),
                Text(_taskCountlist[index].sum.toString(), style: TextTheme.of(context).labelSmall),
              ],
            ),
          ),
        );
      },
    ),
  );
}


}