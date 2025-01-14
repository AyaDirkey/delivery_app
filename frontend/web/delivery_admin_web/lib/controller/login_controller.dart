import 'dart:convert';

import 'package:delivery_admin_web/core/class/status_request.dart';
import 'package:delivery_admin_web/core/constant/routes.dart';
import 'package:delivery_admin_web/core/functions/handling_data.dart';
import 'package:delivery_admin_web/core/functions/valid_input.dart';
import 'package:delivery_admin_web/core/services/services.dart';
import 'package:delivery_admin_web/data/datasource/static/remote/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class LoginController extends GetxController {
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

  LoginData loginData = LoginData(Get.find());
  StatusRequest statusRequest = StatusRequest.none;

  String? warningMessage;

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
        if (response["status"] == 200 &&
            response['data']['user']['type'] == "A") {
          appServices.sharedPreference
              .setInt("user_id", response['data']['user']['id']);
          appServices.sharedPreference.getInt("user_id");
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
          if (response["data"]["user"]["images"].isNotEmpty) {
            await appServices.sharedPreference.setString(
                "image", response["data"]["user"]["images"][0]["path"]);
          }
          if (response["data"]["user"]["location"] != null) {
            await appServices.sharedPreference.setString(
                "location", jsonEncode(response["data"]["user"]["location"]));
          }
          await appServices.saveToken(response['data']['token']);

          appServices.sharedPreference.setString("step", "1");
          Get.offNamed(AppRoute.homescreen);

        } else {
          warningMessage = "login11".tr;
          // warningDialog(
          //     loginMethod == "email"
          //         ? "Incorrect Email Or Password"
          //         : "Incorrect Phone Or Password");
        }
      }
      update();
    } else {
      developer.log("Not Valid");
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
