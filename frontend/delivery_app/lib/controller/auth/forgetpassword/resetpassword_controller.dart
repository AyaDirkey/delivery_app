import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class ResetPasswordController extends GetxController {
  resetpassword();
}

class ResetPasswordControllerImp extends ResetPasswordController { 
  GlobalKey<FormState> formsate = GlobalKey<FormState>();
  StatusRequest statusRequest= StatusRequest.none;

  
  late TextEditingController password; 
  late TextEditingController repassword; 

  bool isShowPassword = true;

  showPassword (){
    isShowPassword = isShowPassword ? false : true;
    update();
  }

  @override
  resetpassword() {
    var formdata = formsate.currentState;
    if(formdata!.validate()){
      print("valid");
      Get.offNamed(AppRoute.successResetpassword);
    }
    else {
      print("Not Valid");
    }
     
  }

  @override
  void onInit() { 
    password = TextEditingController(); 
    repassword = TextEditingController(); 
    super.onInit();
  }

  @override
  void dispose() { 
    password.dispose(); 
    repassword.dispose(); 
    super.dispose();
  }
}