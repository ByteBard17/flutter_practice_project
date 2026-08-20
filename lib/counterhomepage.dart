import 'package:flutter/material.dart';

class Counterhomepage extends StatefulWidget {
  const Counterhomepage({super.key});

  @override
  State<Counterhomepage> createState() => _CounterhomepageState();
}

class _CounterhomepageState extends State<Counterhomepage> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    CounterController counterController=CounterControllerInheritedWidget.getObject(context).counterController;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
            counterController.incrementcount();
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text('Counter App'),
        backgroundColor: Colors.greenAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,

          children: [
            Text('Counter'),
            ListenableBuilder(
              listenable: counterController, 
              builder: (BuildContext context, Widget? child) {

           return Text("${CounterControllerInheritedWidget.getObject(context).counterController.count}");
                },
            ),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,MaterialPageRoute(builder: (context) => SettingsPage()),
                );
              },
              child: Text('Go To Settings'),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key,});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    CounterController counterController=context.dependOnInheritedWidgetOfExactType<CounterControllerInheritedWidget>()!.counterController;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          setState(() {
          counterController.incrementcount();
          });
          },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text('Settings page'),
        backgroundColor: Colors.yellow,
      ),
      body: Center(
        child: 
        Column(
          mainAxisAlignment: .center,
          children: [
            Text('Counter'),
            ListenableBuilder(listenable: counterController, builder: (BuildContext context, Widget? child) 
            {
         return Text("${counterController.count}");

              },
          )
          
          
          ])),
    );
  }
}

class CounterController extends ChangeNotifier{
    int count=0;
    void incrementcount(){
      notifyListeners();
      count++;
    }
}
class CounterControllerInheritedWidget extends InheritedWidget{
  final CounterController counterController;
  CounterControllerInheritedWidget({required super.child, required this.counterController});

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return true;
  }
  static CounterControllerInheritedWidget getObject(BuildContext context){
    return context.dependOnInheritedWidgetOfExactType<CounterControllerInheritedWidget>()!;
  }
  
}