import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class NewCounterpage  extends StatefulWidget {
  const NewCounterpage ({super.key});

  @override
  State<NewCounterpage > createState() => _NewCounterpageState();
}

class _NewCounterpageState extends State<NewCounterpage> {
  @override
  Widget build(BuildContext context) {
    final cconroller=context.read<C_Controller>();
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){cconroller.incrementcount();}),
      appBar: AppBar(
        title: Text('Provider used counter control'),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Counter'),
            Consumer<C_Controller>(
              builder: (
                BuildContext context, 
                C_Controller cconroller, Widget? child) 
                {
                  
            return Text("${cconroller.count}");
                  },
            ),
        ],)
      ),
    );
  }
}

class C_Controller extends ChangeNotifier{
  int count=0;
  void incrementcount(){
    count++;
    notifyListeners();
  }
}