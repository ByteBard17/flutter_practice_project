import 'package:flutter/material.dart';
import 'package:flutter_project/counterhomepage.dart';
import 'package:flutter_project/new_counterpage.dart';
import 'package:flutter_project/todolistcontroller.dart';
import 'package:flutter_project/todoscreen.dart';
import 'package:provider/provider.dart';

class Myapp extends StatefulWidget {
  const Myapp({super.key});

  @override
  State<Myapp> createState() => _MyappState();
}

class _MyappState extends State<Myapp> {
 
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=>C_Controller()),
        ChangeNotifierProvider(create: (_)=>Todolistcontroller())
      ],
      child: MaterialApp(
        home:Todoscreen()
      ),
    );
  }
}
