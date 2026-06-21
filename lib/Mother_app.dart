import 'package:flutter/material.dart';
import 'package:flutter_project/myapp.dart';
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       title: "Test App",
      home: myapp(),
    );
  }
}
