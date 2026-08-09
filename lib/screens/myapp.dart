import 'package:flutter/material.dart';
import 'package:flutter_project/screens/counterhomepage.dart';

class Myapp extends StatefulWidget {
  const Myapp({super.key});

  @override
  State<Myapp> createState() => _MyappState();
}

class _MyappState extends State<Myapp> {
 
  @override
  Widget build(BuildContext context) {
    return CounterControllerInheritedWidget(
      counterController: CounterController(),
      child: MaterialApp(
        home:Counterhomepage()
      ),
    );
  }
}
