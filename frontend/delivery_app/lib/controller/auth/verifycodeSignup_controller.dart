import 'package:frontend/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class VerifyCodeControllerSignup extends GetxController {
  checkCode();
  goToSuccessSignUp();
}

class VerifyCodeControllerSignupImp extends VerifyCodeControllerSignup {  

  late String verifycode  ; 

  String? nextpage;

  String? email;

  @override
  checkCode() {}

    @override
  goToSuccessSignUp() {
    Get.offAllNamed(AppRoute.successSignup);
  }

  @override
  void onInit() {
    email = Get.arguments["email"];
    super.onInit();
  }

}