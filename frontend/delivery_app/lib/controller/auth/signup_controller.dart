import 'dart:convert';

import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

abstract class SignUpController extends GetxController {
  signUp();
  goToSignIn();
}

class SignUpControllerImp extends SignUpController {
  //late TextEditingController username;
  late TextEditingController phone;
  late TextEditingController password;
  late TextEditingController confirmPassword;

  @override 
  Future signUp() async{
    var response = await http.post(
      Uri.parse("http://192.168.1.13:8000/api/register"),
      body: <String, String> {
        'number' : phone.text,
        'password' : password.text,
      }
    );
    if(response.statusCode==200){
      var js = jsonDecode(response.body);
      String token = js['token'];
      print("The token is $token");
      Get.offNamed(AppRoute.verfiyCodeSignUp); 
    }
    else{
      print(response.statusCode);
      print("________________________sorry");
    } 
    
  }

  @override
  goToSignIn() {
    Get.offNamed(AppRoute.login);
  }

  @override
  void onInit() {
    //username = TextEditingController() ; 
    phone = TextEditingController() ; 
    password = TextEditingController();
    confirmPassword = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    //username.dispose();
    phone.dispose();
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }
}