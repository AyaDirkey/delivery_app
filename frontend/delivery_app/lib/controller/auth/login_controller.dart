import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/auth/login.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
  changeLoginMethod(String method);
  setDriver();
}

class LoginControllerImp extends LoginController {
  LoginData loginData = LoginData(Get.find());

  GlobalKey<FormState> formsate = GlobalKey<FormState>();

  late TextEditingController phone;
  late TextEditingController password;
  late TextEditingController email;

  bool isShowPassword = true;

  AppServices appServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  String? loginMethod;

  bool isDriver = false;

  @override
  setDriver(){
    isDriver = !isDriver;
    update();
  }

  showPassword() {
    isShowPassword = isShowPassword ? false : true;
    update();
  }

  @override
  changeLoginMethod(method) {
    if (method == "phone") {
      loginMethod = "phone";
    } else if (method == "email") {
      loginMethod = "email";
    }
    update();
  }

  @override
  login() async {
    var formdata = formsate.currentState;
    if (formdata!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      // ignore: prefer_typing_uninitialized_variables
      var response;
      if (loginMethod == "phone") {
        response = await loginData.postdataPhone(
            "0${convertNumber(phone.text)}", password.text);
      } else if (loginMethod == "email") {
        response = await loginData.postdataEmail(email.text, password.text);
      }

      developer.log("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if (statusRequest == StatusRequest.success) {
        if (response["status"] == 200) {
          appServices.sharedPreference
              .setInt("user_id", response['data']['user']['id']);
          int? userid = appServices.sharedPreference
              .getInt("user_id");
          appServices.sharedPreference
              .setString("first_name", response['data']['user']['first_name']);
          appServices.sharedPreference
              .setString("last_name", response['data']['user']['last_name']);
          appServices.sharedPreference
              .setString("email", response['data']['user']['email']);
          appServices.sharedPreference
              .setString("number", response['data']['user']['number']);
          appServices.sharedPreference
              .setString("type", response['data']['user']['type']);
          
          if (response['data']['user']['location_id'] != null) {
            appServices.sharedPreference
                .setInt("location_id", response['data']['user']['location_id']);
          }
          if(response["data"]["user"]["images"].isNotEmpty){
             await appServices.sharedPreference
              .setString("image", response["data"]["user"]["images"][0]["path"]);
          }
          if(response["data"]["user"]["location"] != null){
            await appServices.sharedPreference
              .setString("location", jsonEncode(response["data"]["user"]["location"]));
          }
          await appServices.saveToken(response['data']['token']);
          if (response['data']['user']["email_verified_at"] == null) {
            Get.toNamed(AppRoute.verfiyCodeSignUp);
          } else {
            appServices.sharedPreference.setString("step", "2");
            Get.offNamed(AppRoute.homePage);
          }

          FirebaseMessaging.instance.subscribeToTopic("users");
          FirebaseMessaging.instance.subscribeToTopic("users$userid");

        } else {
          warningDialog(
              loginMethod == "email"
                  ? "Incorrect Email Or Password"
                  : "Incorrect Phone Or Password");
        }
      } 
      update();
    } else {
      developer.log("Not Valid");
    }
  }

  @override
  goToSignUp() {
    Get.offNamed(AppRoute.signUp);
  }

  @override
  void onInit() {
    /*FirebaseMessaging.instance.getToken().then(
      (value){
      String? token = value;
      print("token is -----------$token");
      
    });*/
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

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoute.forgetPassword);
  }
}
