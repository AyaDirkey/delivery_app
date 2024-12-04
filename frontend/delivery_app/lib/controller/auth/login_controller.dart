//import 'dart:convert';

import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
//import 'package:http/http.dart' as http;

abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class LoginControllerImp extends LoginController {
  GlobalKey<FormState> formsate = GlobalKey<FormState>(); 

  late TextEditingController phone;
  late TextEditingController password;

  bool isShowPassword = true;

  showPassword (){
    isShowPassword = isShowPassword ? false : true;
    update();
  }

  @override
  Future login() async{
    var formdata = formsate.currentState;
    if(formdata!.validate()){
      print("valid");
      /*var response = await http.post(
      Uri.parse("http://192.168.1.13:8000/api/login"),
       headers: {
         'Accept': 'application/json',
       },
      body: <String, String> {
        'number' : "0" + convertNumber(phone.text),
        'password': password.text,
      }
    );
    print(response.statusCode);
    if(response.statusCode==200){
      var jsonResponse = json.decode(response.body);
      String token = jsonResponse['data']['token'];
      print("The token is $token");
      Get.offNamed(AppRoute.homePage);
    }
    else{
      print("________________________sorry");
    } */
    }
    else {
      print("Not Valid");
    }
    
  }

  @override
  goToSignUp() {
    Get.offNamed(AppRoute.signUp);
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