import 'package:flutter/material.dart';

CounterController counterController=CounterController();

class Counterhomepage extends StatefulWidget {
  const Counterhomepage({super.key});

  @override
  State<Counterhomepage> createState() => _CounterhomepageState();
}

 
class _CounterhomepageState extends State<Counterhomepage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counterController.counterincrement();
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

              return Text("${counterController.count}");

               },
              ),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => 
                    SettingsPage()),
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
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: (){
            counterController.counterincrement();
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
            ListenableBuilder(
              
              listenable: counterController, 
              builder: (BuildContext context, Widget? child) {  
              return Text("${counterController.count}");
              },
              )
          
          
          ])),
    );
  }
}

class CounterController extends ChangeNotifier{
    int count=0;

    void counterincrement(){
      count++;
      notifyListeners();
    }
}