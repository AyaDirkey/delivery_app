import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class VerifyCodeResetPasswordController extends GetxController {
  checkCode();
  goToResetPassword(String verificationCode);
}

class VerifyCodeResetPasswordControllerImp extends VerifyCodeResetPasswordController {  
  StatusRequest statusRequest = StatusRequest.none;

  @override
  checkCode() {}

    @override
  goToResetPassword(String verificationCode) {
    Get.offNamed(AppRoute.resetPassword);
  }

}