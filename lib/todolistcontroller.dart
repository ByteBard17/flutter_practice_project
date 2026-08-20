import 'package:flutter/foundation.dart';
import 'package:flutter_project/Todo.dart';

class Todolistcontroller extends ChangeNotifier{
  List<Todo> todoList=[];

  void add(Todo item){
      todoList.add(item);
      notifyListeners();
  }
  void changeStatus(int id){
    //todoList.firstWhere((e)=>e.id==id).changeStatus();
    for(Todo item in todoList){
      if(item.id==id){
        item.changeStatus();
      }
    }
    notifyListeners();
  }

}