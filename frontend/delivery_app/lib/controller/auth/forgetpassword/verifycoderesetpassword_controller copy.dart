import 'package:frontend/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class VerifyCodeResetPasswordController extends GetxController {
  checkCode();
  goResetPassword();
}

class VerifyCodeResetPasswordControllerImp extends VerifyCodeResetPasswordController {  

  late String verifycode; 

  @override
  checkCode() {}

    @override
  goResetPassword() {
    Get.offNamed(AppRoute.resetPassword);
  }

}