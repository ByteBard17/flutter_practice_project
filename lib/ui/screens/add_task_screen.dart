import 'package:flutter/material.dart';
import 'package:flutter_project/data/service/network_caller.dart';
import 'package:flutter_project/data/urls.dart';
import 'package:flutter_project/ui/controller/auth_controller.dart';
import 'package:flutter_project/ui/screens/main_bottom_nav_holder_screen.dart';
import 'package:flutter_project/widgets/snackbar.dart';
import 'package:flutter_project/widgets/tm_appbar.dart';

class AddTaskScreen extends StatefulWidget {
  static String name = '/add_task_screen';

  const AddTaskScreen(  {super.key});

  
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  TextEditingController subectcontroller=TextEditingController();
  TextEditingController descriptioncontroller=TextEditingController();
  final GlobalKey<FormState> _formkey=GlobalKey<FormState>();
  bool createTaskInProgress=false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_Appbar(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              const SizedBox(height: 56),
          
              Text(
                'Add New Task',
                style: Theme.of(context).textTheme.titleLarge,
              ),
          
              const SizedBox(height: 10),
          
              TextFormField(
                controller: subectcontroller,
                
                validator: (String? value){
                  if(value?.isEmpty ?? true){
                    return 'Enter Subject';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  hintText: 'Subject',
                ),
              ),
          
              TextFormField(
                controller: descriptioncontroller,
                validator: (String? value){
                  if(value?.isEmpty ?? true){
                    return 'Enter a Description';
                  }
                  return null;
                },
                minLines: 4,
                maxLines: 6,
                decoration: const InputDecoration(
                  hintText: 'Description',
                  contentPadding: EdgeInsets.all(8),
                ),
              ),
          
              const SizedBox(height: 59),
          
              Center(
                child: Visibility(
                  visible: createTaskInProgress==false,
                  replacement: Center(
                    child: CircularProgressIndicator(),
                  ),
                  child: FilledButton(
                    onPressed: _createTaskButton,
                    child: const Text('Create Task'),
                  ),
                ),
              ),
          
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
  
  Future<void> _createTask()async{
    createTaskInProgress=true;
    setState(() {});
   Map<String,dynamic> body={
    "title":subectcontroller.text.trim(),
    "description": descriptioncontroller.text.trim(),
    "status":"New"
    };
    
    NetworkResponse response=await NetworkCaller.postRequest(Urls.createnewtaskurl, body);

    if(response.isSuccess){
        showsnackbar(context, 'Task Created Successfully');
        Navigator.pop(context);
        
    }
    else{
      showsnackbar(context, response.errorMessage);
    }
      createTaskInProgress=false;
      setState(() {
        
      });
  }
  
  void _createTaskButton() {
    if(_formkey.currentState!.validate())
    _createTask();
  }
  void _clearTextFields(){
    subectcontroller.clear();
    descriptioncontroller.clear();
  }
  @override
  dispose(){
    subectcontroller.dispose();
    descriptioncontroller.dispose();
    super.dispose();
  }
}