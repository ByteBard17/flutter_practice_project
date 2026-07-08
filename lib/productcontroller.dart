import 'dart:convert';

import 'package:flutter/rendering.dart';
import 'package:flutter_project/model/product_model.dart';
import 'package:flutter_project/utils/urls.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class Productcontroller {
  List<Products>products=[];
  Future fetchproduct() async {
    final response = await http.get(Uri.parse(Urls.getproducts));
    print(response.statusCode);
    if(response.statusCode==200){
      final data=jsonDecode(response.body);
      ProductModel model=ProductModel.fromJson(data);
      products=model.products ?? [];

    }
 
  }
  Future<bool>deleteproduct(String product_id) async {
      final response=await http.get(Uri.parse(Urls.deleteproduct(product_id)));
      if(response.statusCode==200){
          return true;
      }else{
        return false;
      }
  
  }  
  Future<bool>editproduct(String product_id)async{
    final response =await http.get(Uri.parse(Urls.editproduct(product_id)));
    if(response.statusCode==200){
      return true;
    }
    else{
      return false;
    }
  }
  Future<bool>createproduct(String name,int id,int qty,int price,int stock)async{
    final response = await http.post(Uri.parse(Urls.createproduct),
    body:{
        "name": name,
        "id":id,
        "qty":qty,
        "price":price,
        "stock":stock
  
  });
    if(response.statusCode==200){
      fetchproduct();
      return true;
    }
    else return false;
  }
}
