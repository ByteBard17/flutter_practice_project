import 'dart:convert';

import 'package:flutter_project/data/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
class AuthController {
  
  static final String _tokenkey='token';
  static final String _userkey='user';
  
  static String? accessToken;
  static UserModel? user;  

  static Future<void> saveUserData(String token,UserModel usermodel)async {
    SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
    sharedPreferences.setString(_tokenkey, token);
    sharedPreferences.setString(_userkey, (jsonEncode(usermodel.toJson())));
    accessToken=token;
    user=usermodel;
  }

  static Future<void> getUserData()async{
    SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
    String? token=sharedPreferences.getString(_tokenkey);
    if(token!=null){
      accessToken=token;
      user=UserModel.fromJson(jsonDecode(sharedPreferences.getString(_userkey)!));
    }


  }
  static Future<bool> isUserAlreadyLoggedIn()async{
    SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
    String? token=sharedPreferences.getString(_tokenkey);
    return token !=null;
  }

  static Future<void> clearUserData()async{
    SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
    await sharedPreferences.clear();
  }

}