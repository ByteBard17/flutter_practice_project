import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class myapp extends StatefulWidget {
   myapp({super.key});

  @override
  State<myapp> createState() => _myappState();
}

class _myappState extends State<myapp> {


List users =[];
Future fetchusers()async{
  final Response=await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
  if(Response.statusCode==200){
    users=jsonDecode(Response.body);
  }
}

 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchusers();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Api Cheakker app',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user=users[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(user['name'][0])),
              title: Text(user['name']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text("Id: ${user['id']}"),
                Text("Email: ${user['email']}"),
                
                ]),
            ),
          );
        },
      ),
    );
  }
}