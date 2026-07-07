import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_project/productcontroller.dart';
import 'package:flutter_project/widget/product_card.dart';
import 'package:http/http.dart' as http;

class myapp extends StatefulWidget {
  myapp({super.key});

  @override
  State<myapp> createState() => _myappState();
}
class _myappState extends State<myapp> {
Productcontroller productcontroller=Productcontroller();
Future fetchdata()async{
  await productcontroller.fetchproduct();
  setState(() {
    
  });
}
 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchdata();
    
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Products',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: .7,
          crossAxisSpacing: 6,
        ),
        itemCount: productcontroller.products.length,
        itemBuilder: (context, index) {
          
          return ProductCard(product: productcontroller.products[index],);
        },
      ),
    );
  }
}
