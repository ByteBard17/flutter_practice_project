import 'package:flutter/material.dart';
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('summation app'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
    );
  }
}
