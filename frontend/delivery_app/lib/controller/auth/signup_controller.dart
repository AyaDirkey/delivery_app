//import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/auth/signup.dart';
import 'package:frontend/view/widget/auth/invalid_credentials_warning.dart';
import 'package:get/get.dart';
//import 'package:http/http.dart' as http;

abstract class SignUpController extends GetxController {
  signUp();
  goToSignIn();
}

class SignUpControllerImp extends SignUpController {
  SignupData signupData = SignupData(Get.find());

  GlobalKey<FormState> formsate = GlobalKey<FormState>();

  AppServices appServices = Get.find();

  late TextEditingController firstName;
  late TextEditingController lastName;
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;

  bool isShowPassword = true;

  StatusRequest statusRequest = StatusRequest.none;

  List data = [];

  showPassword() {
    isShowPassword = isShowPassword ? false : true;
    update();
  }

  @override
  signUp() async {
    var formdata = formsate.currentState;
    if (formdata!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await signupData.postdata(firstName.text, lastName.text,
          email.text, "0${convertNumber(phone.text)}", password.text);
      print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if (statusRequest == StatusRequest.success) {
        if (response["status"] == 200) {
          appServices.sharedPreference
              .setInt("user_id", response['data']['user']['id']);
          int? userid = appServices.sharedPreference.getInt("user_id");
          appServices.sharedPreference
              .setString("first_name", response['data']['user']['first_name']);
          appServices.sharedPreference
              .setString("last_name", response['data']['user']['last_name']);
          appServices.sharedPreference
              .setString("email", response['data']['user']['email']);
          appServices.sharedPreference
              .setString("number", response['data']['user']['number']);
          await appServices.saveToken(response['data']['token']);

          FirebaseMessaging.instance.subscribeToTopic("users");
          FirebaseMessaging.instance.subscribeToTopic("users$userid");
          
          Get.offNamed(AppRoute.verfiyCodeSignUp);
        } else {
          InvalidCredentialsWarning warning =
              InvalidCredentialsWarning("Phone Number or Email Already Exists");
          warning.warningDialog();
          statusRequest = StatusRequest.failure;
        }
      } else {
        InvalidCredentialsWarning warning =
            InvalidCredentialsWarning("Phone Number or Email Already Exists");
        warning.warningDialog();
        statusRequest = StatusRequest.failure;
      }
      update();
    }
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
    phone = TextEditingController();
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
