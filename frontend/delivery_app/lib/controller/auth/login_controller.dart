import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/auth/login.dart';
import 'package:get/get.dart';


abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class LoginControllerImp extends LoginController {
  LoginData loginData = LoginData(Get.find());

  GlobalKey<FormState> formsate = GlobalKey<FormState>(); 
  
  late TextEditingController phone;
  late TextEditingController password;

  bool isShowPassword = true;

  AppServices appServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  showPassword (){
    isShowPassword = isShowPassword ? false : true;
    update();
  }

  @override
  login() async{
    var formdata = formsate.currentState;
    if(formdata!.validate()){
      statusRequest = StatusRequest.loading;
      update();
      var response = await loginData.postdata(
        "0${convertNumber(phone.text)}", 
        password.text
      );
      print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if(statusRequest == StatusRequest.success){
        appServices.sharedPreference.setInt("id", response['data']['user_id']);
        appServices.sharedPreference.setString("firstName", response['data']['first_name']);
        appServices.sharedPreference.setString("lastName", response['data']['last_name']);
        appServices.sharedPreference.setString("email", response['data']['email']);
        appServices.sharedPreference.setString("number", response['data']['number']);
        Get.offNamed(AppRoute.homePage);
      }
      else{
        Get.defaultDialog(
          backgroundColor: AppColor.black,
          
          title: "warning", 
          middleText: "Email Or Password Not Correct"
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