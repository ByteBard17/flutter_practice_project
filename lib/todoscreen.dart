import 'package:flutter/material.dart';
import 'package:flutter_project/Todo.dart';
import 'package:flutter_project/todolistcontroller.dart';
import 'package:provider/provider.dart';

class Todoscreen extends StatefulWidget {
  const Todoscreen({super.key});

  @override
  State<Todoscreen> createState() => _TodoscreenState();
}

class _TodoscreenState extends State<Todoscreen> {
  @override
  Widget build(BuildContext context) {
    final todolistcontroller=context.read<Todolistcontroller>();
    final todolist=todolistcontroller.todoList;
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        todolistcontroller.add(Todo(title: "fixed todo"));
      },child: Icon(Icons.add),),
      appBar: AppBar(
        title: Text('TodoListScreen'),
      ),
      body: Consumer<Todolistcontroller>(
        
        builder: (BuildContext context, _, Widget? child)
         {
           return ListView.builder(
          itemCount: todolist.length,
          itemBuilder: (context,index){
            return ListTile(
              onTap: () {
                todolistcontroller.changeStatus(todolist[index].id);
              },
              title: Text(todolist[index].title,
              style: TextStyle(
                decoration: todolist[index].isdone? TextDecoration.lineThrough:null,
              ),),
            );
          }
          );
           },
       
      ),
    );
  }
}