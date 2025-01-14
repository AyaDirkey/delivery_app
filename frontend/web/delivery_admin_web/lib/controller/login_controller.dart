import 'package:delivery_admin_web/core/constant/routes.dart';
import 'package:delivery_admin_web/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'dart:developer' as developer;

abstract class LoginController extends GetxController{
  login();
  changeLoginMethod(String method);
}
class LoginControllerImp extends LoginController {

  GlobalKey<FormState> formsate = GlobalKey<FormState>();

  late TextEditingController phone;
  late TextEditingController password;
  late TextEditingController email;
  
  AppServices appServices = Get.find();

  String? loginMethod;

  bool isShowPassword = true;

  showPassword() {
    isShowPassword = isShowPassword ? false : true;
    update();
  }

  @override
  changeLoginMethod(String method) {
     if (method == "phone") {
      loginMethod = "phone";
    } else if (method == "email") {
      loginMethod = "email";
    }
    update();
  }

  @override
  login() async{
    var formdata = formsate.currentState;
    if (formdata!.validate()) {
      Get.toNamed(AppRoute.homescreen);
    }
    
  }

  @override
  void onInit() {
    phone = TextEditingController();
    password = TextEditingController();
    email = TextEditingController();
    loginMethod = "phone";
    super.onInit();
  }

  @override
  void dispose() {
    phone.dispose();
    password.dispose();
    email.dispose();
    super.dispose();
  }

}