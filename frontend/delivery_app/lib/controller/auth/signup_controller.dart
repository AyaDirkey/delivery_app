//import 'dart:convert';
import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
//import 'package:http/http.dart' as http;

abstract class SignUpController extends GetxController {
  signUp();
  goToSignIn();
}

class SignUpControllerImp extends SignUpController {
  GlobalKey<FormState> formsate = GlobalKey<FormState>(); 

  late TextEditingController firstName;
  late TextEditingController lastName;
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;

  bool isShowPassword = true;

  showPassword (){
    isShowPassword = isShowPassword ? false : true;
    update();
  }

  @override 
  Future signUp() async{
    var formdata = formsate.currentState;
    if(formdata!.validate()){
      print("valid");
      Get.offNamed(AppRoute.verfiyCodeSignUp); 

    }
    else {
      print("Not Valid");
    }
    /*var response = await http.post(
      Uri.parse("http://192.168.1.13:8000/api/register"),
      headers: {
         'Accept': 'application/json',
       },
      body: <String, String> {
        'first_name' : firstName.text,
        'last_name' : lastName.text,
        'number' : phone.text,
        'password' : password.text,
      }
    );
      print(response.statusCode);
      var js = json.decode(response.body);
      print(js);
    if(response.statusCode==200){
       var jsonResponse = json.decode(response.body);
      String token = jsonResponse['data']['token'];
      print("The token is $token");
    }
    else{
      print("________________________sorry");
    } */
    
  }

  @override
  goToSignIn() {
    Get.offNamed(AppRoute.login);
  }

  @override
  void onInit() {
    firstName = TextEditingController();
    lastName = TextEditingController();
    email = TextEditingController();
    phone = TextEditingController() ; 
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    phone.dispose();
    password.dispose();
    email.dispose();
    firstName.dispose();
    lastName.dispose();
    super.dispose();
  }
}