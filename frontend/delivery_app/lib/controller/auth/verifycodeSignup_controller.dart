import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/data/datasource/static/remote/auth/veriftcode_signup.dart';
import 'package:get/get.dart';

abstract class VerifyCodeControllerSignup extends GetxController {
  checkCode();
  goToSuccessSignUp(String verificationCode);
}

class VerifyCodeControllerSignupImp extends VerifyCodeControllerSignup {  
  VerfiyCodeSignUpData verfiyCodeSignUpData = VerfiyCodeSignUpData(Get.find());
  StatusRequest statusRequest= StatusRequest.none;

  String? email;

  @override
  checkCode() {}

    @override
  goToSuccessSignUp(String verificationCode) {

    Get.offAllNamed(AppRoute.successSignup);
  }

  @override
  void onInit() {
    email = Get.arguments["email"];
    super.onInit();
  }

}