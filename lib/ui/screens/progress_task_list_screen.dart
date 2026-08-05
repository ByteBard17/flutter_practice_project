import 'package:flutter/material.dart';
import 'package:flutter_project/data/model/task_model.dart';
import 'package:flutter_project/data/service/network_caller.dart';
import 'package:flutter_project/data/urls.dart';
import 'package:flutter_project/ui/screens/new_task_list_screen.dart';
import 'package:flutter_project/widgets/snackbar.dart';
import 'package:flutter_project/widgets/task_card.dart';

class ProgressTaskListScreen extends StatefulWidget {
  const ProgressTaskListScreen({super.key});

  @override
  State<ProgressTaskListScreen> createState() => _ProgressTaskListScreenState();
}

class _ProgressTaskListScreenState extends State<ProgressTaskListScreen> {
  bool _getProgressTaskListInProgress=false;
  List<TaskModel> progressTaskList=[];
  @override
  void initState(){
    super.initState();
    _getProgressTaskList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          spacing: 8,
          children: [
            SizedBox(), 
            Visibility(
              visible: _getProgressTaskListInProgress==false,
              replacement: Center(child: CircularProgressIndicator()),
              child: ListView.builder(
                shrinkWrap: true,
                primary: false,
                itemCount: progressTaskList.length,
                itemBuilder: (context,index){
                 return TaskCard(
                    color: Colors.amber,
                    text: progressTaskList[index].status,
                    taskmodel: progressTaskList[index],
                    refreshlist: (){_getProgressTaskList();},);
              }),
            )
            
            ],
        ),
      ),
    );
  }
Future<void> _getProgressTaskList()async{
  _getProgressTaskListInProgress=true;
  setState(() {});
  NetworkResponse response=await NetworkCaller.getResponse(Urls.getProgressTaskurl);
  if(response.isSuccess){
    List<TaskModel> list=[];
    for(Map<String,dynamic> item in response.body['data']){
      list.add(TaskModel.fromJson(item));
    }
    progressTaskList=list;
  }
  else{
    showsnackbar(context, response.errorMessage);
  }
  _getProgressTaskListInProgress=false;
  setState(() {});
}
}