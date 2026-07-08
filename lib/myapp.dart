import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_project/model/product_model.dart';
import 'package:flutter_project/productcontroller.dart';
import 'package:flutter_project/widget/product_card.dart';
import 'package:http/http.dart' as http;

class myapp extends StatefulWidget {
  myapp({super.key});

  @override
  State<myapp> createState() => _myappState();
}

class _myappState extends State<myapp> {
  Productcontroller productcontroller = Productcontroller();
  TextEditingController productNamecontroller=TextEditingController();
  TextEditingController productIdcontroller=TextEditingController();
  TextEditingController productQtycontroller=TextEditingController();
  TextEditingController productpricecontroller=TextEditingController();
  TextEditingController productstockcontroller=TextEditingController();
  Future fetchdata() async {
    await productcontroller.fetchproduct();
    setState(() {});
  }

  productDialogue({required bool isUpdate}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isUpdate ?'Update Product' :'Add Product'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: productNamecontroller,
              decoration: InputDecoration(label: Text('Name'))),
            TextField(
              controller: productIdcontroller,
              decoration: InputDecoration(label: Text('Id'))),
            TextField(
              controller: productQtycontroller,
              decoration: InputDecoration(label: Text('Quantity'))),
            TextField(
              controller: productpricecontroller,
              decoration: InputDecoration(label: Text('Price'))),
            TextField(
              controller: productstockcontroller,
              decoration: InputDecoration(label: Text('Stock'))),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Cancel'),
                ),
                ElevatedButton(onPressed: ()  {
                 setState(() async{
                 await productcontroller.createproduct(productNamecontroller.toString(),int.parse(productIdcontroller.toString()),int.parse(productQtycontroller.toString()),int.parse(productpricecontroller.toString()),int.parse(productstockcontroller.toString()));
                   
                 });
                  Navigator.pop(context);
                }, child: Text('Submit')),
              ],
            ),
          ],
        ),
      ),
    );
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
          return ProductCard(
            product: productcontroller.products[index],
            onDelete: () {
              productcontroller
                  .deleteproduct(productcontroller.products[index].id as String)
                  .then((value) async {
                    if (value) {
                      await productcontroller.fetchproduct();
                      setState(() {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('The Item has been deleted')),
                        );
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('something went wrong...!')),
                      );
                    }
                  });
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          productDialogue(isUpdate: true);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
