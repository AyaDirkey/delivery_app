import 'dart:convert';

import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class LoginControllerImp extends LoginController {
  late TextEditingController phone;
  late TextEditingController password;

  @override
  Future login() async{
    var response = await http.post(
      Uri.parse("http://192.168.1.13:8000/api/login"),
      body: <String, String> {
        'number' : phone.text,
        'password': password.text,
      }
    );
    if(response.statusCode==200){
      var js = jsonDecode(response.body);
      String token = js['token'];
      print("The token is $token");
    }
    else{
      print(response.statusCode);
      print(response.headers);
      print("________________________sorry");
    } 
  }

  @override
  goToSignUp() {
    Get.toNamed(AppRoute.signUp);
  }

  @override
  void onInit() {
    phone = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    phone.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoute.forgetPassword);
  }
}