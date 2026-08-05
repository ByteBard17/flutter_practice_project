import 'package:flutter/material.dart';
import 'package:flutter_project/data/model/task_model.dart';
import 'package:flutter_project/data/service/network_caller.dart';
import 'package:flutter_project/data/urls.dart';
import 'package:flutter_project/ui/screens/new_task_list_screen.dart';
import 'package:flutter_project/widgets/snackbar.dart';
import 'package:flutter_project/widgets/task_card.dart';

class CompletedTaskListScreen extends StatefulWidget {
  const CompletedTaskListScreen({super.key});

  @override
  State<CompletedTaskListScreen> createState() => _CompletedTaskListScreenState();
}

class _CompletedTaskListScreenState extends State<CompletedTaskListScreen> {
  bool _getCompletedTaskListInProgress=false;
  List<TaskModel> _completedTaskList=[];
  @override
  void initState(){
    super.initState();
    _getCompletedTaskList();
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
              visible: _getCompletedTaskListInProgress==false,
              replacement: Center(child: CircularProgressIndicator()),
              child: ListView.builder(
                shrinkWrap: true,
                primary: false,
                itemCount: _completedTaskList.length,
                itemBuilder: (context,index){
                return TaskCard(taskmodel: _completedTaskList[index],
                 refreshlist: (){_getCompletedTaskList();});
              }),
            )
           
            ],
        ),
      ),
    );
  }
  Future<void> _getCompletedTaskList()async{
      _getCompletedTaskListInProgress=true;
      setState(() {});
      NetworkResponse response=await NetworkCaller.getResponse(Urls.getCompletedTaskurl);
      if(response.isSuccess){
        List<TaskModel> list=[];
        for(Map<String,dynamic> item in response.body['data']){
          list.add(TaskModel.fromJson(item));
        }
        _completedTaskList=list;
      }
      else{
        showsnackbar(context, response.errorMessage);
      }
      _getCompletedTaskListInProgress=false;
      setState(() {});
  }
}
