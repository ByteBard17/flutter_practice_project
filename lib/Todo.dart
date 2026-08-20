class Todo {
  String title='demo item';
  int id=DateTime.timestamp().millisecondsSinceEpoch;
  bool isdone=false;
  Todo({required this.title});
  
  void changeStatus(){
    isdone=!isdone;
  }
}