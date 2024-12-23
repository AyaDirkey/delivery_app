import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/auth/login.dart';
import 'package:get/get.dart';


abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
  changeLoginMethod(String method);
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

  showPassword (){
    isShowPassword = isShowPassword ? false : true;
    update();
  }

  @override
  changeLoginMethod(method) {
    if(method == "phone"){
      loginMethod = "phone";
    }
    else if(method == "email"){
      loginMethod = "email";
    }
    update();
  }
  @override
  login() async{
    var formdata = formsate.currentState;
    if(formdata!.validate()){
      statusRequest = StatusRequest.loading;
      update();
      // ignore: prefer_typing_uninitialized_variables
      var response;
      if(loginMethod == "phone"){
        response = await loginData.postdataPhone(
          "0${convertNumber(phone.text)}", 
          password.text
        );
      }
      else if (loginMethod == "email"){
        response = await loginData.postdataPhone(
          "0${convertNumber(phone.text)}", 
          password.text
        );
      }
      
      print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if(statusRequest == StatusRequest.success){
        if(response["message"] == "login succesfully"){
          appServices.sharedPreference.setInt("user_id", response['data']['user']['id']);
          appServices.sharedPreference.setString("first_name", response['data']['user']['first_name']);
          appServices.sharedPreference.setString("last_name", response['data']['user']['last_name']);
          appServices.sharedPreference.setString("email", response['data']['user']['email']);
          appServices.sharedPreference.setString("number", response['data']['user']['number']);
          if(response['data']['user']['location_id'] != null){
            appServices.sharedPreference.setInt("location_id", response['data']['user']['location_id']);
          }
          await appServices.saveToken(response['data']['token']);
          if(response['data']['user']["email_verified_at"] == null){
            Get.toNamed(AppRoute.verfiyCodeSignUp);
          }
          else{
            appServices.sharedPreference.setString("step", "2");
            Get.offNamed(AppRoute.homePage);
          }
          
        }
      }
      else{
        //want to put it in a widget alone and edit it
        Get.defaultDialog(
          backgroundColor: const Color.fromARGB(255, 20, 20, 20),
          titleStyle: const TextStyle(color: AppColor.primaryColor, fontWeight: FontWeight.bold),
          middleTextStyle: const TextStyle(color: AppColor.gray),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          confirm: Container(
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.center,
                colors: [
                  AppColor.redColor,
                  AppColor.primaryColor,
              ]) 
            ),
            margin: const EdgeInsets.only(bottom: 20),
            child: MaterialButton(
              child: const Text(
                "Confirm", 
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: 20
                ),),
              onPressed: (){
                Get.back();
            }),
          ),
          title: "warning", 
          middleText: "Incorrect Email Or Password"
        );
        statusRequest = StatusRequest.failure;
      }
      update();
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