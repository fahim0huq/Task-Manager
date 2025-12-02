import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmanager/Data/models/user_model.dart';

class AuthController {
  static UserModel? usermodel;
  static String? accesstoken;

  static const String _userDatakey= 'user-data';
  static const String _tokenKey = 'token';

  static Future<void> saveUserData(UserModel Model, String token) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_userDatakey, jsonEncode(Model.toJson()));
    await sharedPreferences.setString(_tokenKey, token);
    usermodel =Model;
    accesstoken = token;
  }
  static Future<void> updateUserData(UserModel model) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_userDatakey, jsonEncode(model.toJson()));
    usermodel = model;
  }

  static Future<void> getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    usermodel = UserModel.fromJson(
        jsonDecode(sharedPreferences.getString(_userDatakey)!)
    );

    accesstoken = sharedPreferences.getString(_tokenKey);
  }

  static Future<bool>isUserLoggedIn() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString(_tokenKey);

    if(token!=null){
      await getUserData();
      return true;
    }else {
      return false;
    }

  }

  static Future<void>ClearData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
    accesstoken = null;
    usermodel=null;
  }

}
