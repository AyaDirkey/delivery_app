import 'package:frontend/core/class/statusrequest.dart';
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

  late StatusRequest statusRequest;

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
        if (response['status'] == "success") {
          
        }
        Get.offNamed(AppRoute.homePage);
      }
      else{
      print("________________________sorry");
      }
      update();

      /*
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