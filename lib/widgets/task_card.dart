
  import 'package:flutter/material.dart';
import 'package:flutter_project/data/model/task_model.dart';
import 'package:flutter_project/data/service/network_caller.dart';
import 'package:flutter_project/data/urls.dart';
import 'package:flutter_project/widgets/snackbar.dart';

class TaskCard extends StatefulWidget {
  final Color? color;
  final String? text;
  const TaskCard({super.key, this.color, this.text, required this.taskmodel, required this.refreshlist,});
  final TaskModel taskmodel;
  final VoidCallback refreshlist;
  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
   bool _changeStatusInProgress=false;
   bool _deleteInProgress=false;

  @override
  Widget build(BuildContext context) {
    
        return Card(
          color: Colors.white,
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          elevation: 0,
          child: ListTile(
            title: Text(widget.taskmodel.title),
            subtitle: Column(
              spacing: 3,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.taskmodel.description),
                Text(widget.taskmodel.createdDate),
                SizedBox(height: 6),
                Row(
                  children: [
                    Chip(
                      labelPadding: EdgeInsets.symmetric(
                        vertical: 1,
                        horizontal: 10,
                      ),
                      label: Text(widget.taskmodel.status, style: TextStyle(color: Colors.white)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(23),
                      ),
                      backgroundColor:StatusColor(),
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {
                      onTapDelete();
                      },
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                    Visibility(
                      visible: _changeStatusInProgress==false,
                      replacement: CircularProgressIndicator(),
                      child: IconButton(
                        onPressed: () {_showChangeStatusDialogue(widget.taskmodel.status);},
                        icon: Icon(Icons.edit, color: Colors.blueGrey),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }
       Color StatusColor(){
        switch(widget.taskmodel.status){
          case 'New':return Colors.green;
          case 'Progress': return Colors.amber;
          case 'Cancelled': return Colors.blue;
          case 'Completed': return Colors.deepPurple;
          default:return Colors.black;
        }
      }

      Future<void> onTapDelete()async{
        _deleteInProgress=true;
        setState(() {});
        NetworkResponse response=await NetworkCaller.getResponse(Urls.deletetask(widget.taskmodel.id));
        if(response.isSuccess){
          showsnackbar(context, "deleted successfully");
          widget.refreshlist();
        }
        else{
          showsnackbar(context, response.errorMessage);
        }
      _deleteInProgress=false;
      setState(() {});
      }


      void _showChangeStatusDialogue(String status){
          showDialog(context: context,
            builder: (ctx){
              return AlertDialog(
                title: Text('Change Status'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      title: Text("New"),
                      trailing: isCurrentStatus("New")? Icon(Icons.done): null,
                      onTap: (){
                       onTapChangeStatus('New');}
                    ),
                    ListTile(
                      title: Text("Progress"),
                      trailing: isCurrentStatus("Progress")? Icon(Icons.done): null,
                      onTap: (){
                         onTapChangeStatus('Progress');}
                    ),
                    ListTile(
                      title: Text("Cancelled"),
                      trailing: isCurrentStatus("Cancelled")? Icon(Icons.done): null,
                      onTap: (){
                         onTapChangeStatus('Cancelled');}
                    ),
                    ListTile(
                      title: Text("Completed"),
                      trailing: isCurrentStatus("Completed")? Icon(Icons.done): null,
                      onTap: (){
                        onTapChangeStatus('Completed');
                      }
                    ),
                    
                  ],
                ),
              );
          }
          );
      }
      void onTapChangeStatus(String status){ 
                       if(isCurrentStatus(status))return;  
                         Navigator.pop(context);
                        
                      _changeStatus(status);
      }

      bool isCurrentStatus(String status){
            return widget.taskmodel.status==status;
      }
      
      Future<void> _changeStatus(String status)async{
      
        _changeStatusInProgress=true;
        setState(() {});
        final NetworkResponse response=await NetworkCaller.getResponse(Urls.changeTaskStatus(widget.taskmodel.id, status));
        if(response.isSuccess){
          _changeStatusInProgress=false;
          setState(() {});
          widget.refreshlist();
         
        }
        else{
          _changeStatusInProgress=false;
          setState(() {});
          showsnackbar(context, response.errorMessage);
        }
      }

}

