import 'dart:convert';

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
}
