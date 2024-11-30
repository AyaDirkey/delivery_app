import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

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
  signUp() {
    Get.offNamed(AppRoute.verfiyCodeSignUp); 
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