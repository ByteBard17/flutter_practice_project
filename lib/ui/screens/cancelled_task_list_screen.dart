import 'package:flutter/material.dart';
import 'package:flutter_project/data/model/task_model.dart';
import 'package:flutter_project/data/service/network_caller.dart';
import 'package:flutter_project/data/urls.dart';
import 'package:flutter_project/ui/screens/new_task_list_screen.dart';
import 'package:flutter_project/widgets/snackbar.dart';
import 'package:flutter_project/widgets/task_card.dart';

class CancelledTaskListScreen extends StatefulWidget {
  const CancelledTaskListScreen({super.key});

  @override
  State<CancelledTaskListScreen> createState() => _CancelledTaskListScreenState();
}

class _CancelledTaskListScreenState extends State<CancelledTaskListScreen> {
  bool _getCancelledTaskListInProgress=false;
  List<TaskModel> _cancelledTaskList=[];
  @override
  void initState(){
    super.initState();
    getCancelledTaskList();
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
              visible: _getCancelledTaskListInProgress==false,
              replacement: Center(child: CircularProgressIndicator()),
              child: ListView.builder(
                shrinkWrap: true,
                primary: false,
                itemCount: _cancelledTaskList.length,
                itemBuilder: (coontext,index){
               return TaskCard(
                  taskmodel: _cancelledTaskList[index],
                  text: _cancelledTaskList[index].status,
                  color: Colors.blueGrey,
                  refreshlist: (){
                    getCancelledTaskList();
                  },
                  );
              }),
            )
            
            ],
        ),
      ),
    );
  }
  Future<void> getCancelledTaskList()async{
    _getCancelledTaskListInProgress=true;
    setState(() {});
    NetworkResponse response =await NetworkCaller.getResponse(Urls.getCancelledTaskurl);
    if(response.isSuccess){
      List<TaskModel> list=[];
      for(Map<String,dynamic> item in response.body['data']){
        list.add(TaskModel.fromJson(item));
      }
      _cancelledTaskList=list;
    } 
    else{
      showsnackbar(context, response.errorMessage);
    }
    _getCancelledTaskListInProgress=false;
    setState(() {});
  }
}
