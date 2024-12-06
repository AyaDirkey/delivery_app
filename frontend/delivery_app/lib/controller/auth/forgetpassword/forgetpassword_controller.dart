import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class ForgetPasswordController extends GetxController {
  checkphone();
}

class ForgetPasswordControllerImp extends ForgetPasswordController { 
  StatusRequest statusRequest= StatusRequest.none;

  late TextEditingController email;
  
  GlobalKey<FormState> formsate = GlobalKey<FormState>(); 

  @override
  checkphone() {
    var formdata = formsate.currentState;
    if(formdata!.validate()){
      print("valid");
      Get.offNamed(AppRoute.verfiyCodeResetPassord);
    }
    else {
      print("Not Valid");
    }
  }

  @override
  void onInit() { 
    email = TextEditingController(); 
    super.onInit();
  }

  @override
  void dispose() { 
    email.dispose(); 
    super.dispose();
  }
}