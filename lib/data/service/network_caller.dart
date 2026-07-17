import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart';
import 'package:flutter/material.dart';

class NetworCaller {

  Future<NetworkResponse> getResponse(String url)async{
    try{
      
      Uri uri=Uri.parse(url);
      _logRequest(url);
    Response response=await get(uri);
    final decodedData=jsonDecode(response.body);
    _logResponse(url, response);
    if(response.statusCode==200){
      return NetworkResponse(isSuccess: true, responseCode: response.statusCode,body: decodedData);
    }

    else{
      return NetworkResponse(isSuccess: false,responseCode: response.statusCode);
    }

    }catch(e){
      return NetworkResponse(isSuccess: false, responseCode: -1,errorMessage: e.toString());
    }
  }
  
  Future<NetworkResponse> postRequest(String url,Map<String,dynamic>? body) async {
    try{Uri uri=Uri.parse(url);
    _logRequest(url,body: body);
    final encodedData=jsonEncode(body);
    Response response=await post(uri,
    body: encodedData,
    headers:{'Content-Type':'application/json'}
    );
    _logResponse(url, response);
    if(response.statusCode==201 ||response.statusCode== 200){
      return NetworkResponse(isSuccess: true, responseCode: response.statusCode);
    }
    else{
      return NetworkResponse(isSuccess: false, responseCode: response.statusCode);
    }
    }catch(e){
      return NetworkResponse(isSuccess: false, responseCode: -1,errorMessage: e.toString());
    }

  }



  void _logRequest(String url,{Map<String,dynamic>? body}){
    debugPrint('URL:$url\n Body:$body');
  }
  void _logResponse(String url,Response response){
    debugPrint('URL : $url \n Status Code: ${response.statusCode}\n Body:${response.body},');
  }


}

class NetworkResponse {
  final bool isSuccess;
  final int responseCode;
  final dynamic body;
  final String errorMessage;

  NetworkResponse({
    required this.isSuccess,
    required this.responseCode,
     this.body,
     this.errorMessage='Something went wrong!',
  });
}
