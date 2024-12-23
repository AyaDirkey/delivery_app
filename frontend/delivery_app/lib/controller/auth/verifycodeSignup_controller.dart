import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/auth/veriftcode_signup.dart';
import 'package:frontend/view/widget/auth/invalid_credentials_warning.dart';
import 'package:get/get.dart';

abstract class VerifyCodeControllerSignup extends GetxController {
  checkCode(String verificationCode);
  goToSuccessSignUp();
}

class VerifyCodeControllerSignupImp extends VerifyCodeControllerSignup {  
  VerfiyCodeSignUpData verfiyCodeSignUpData = VerfiyCodeSignUpData(Get.find());
  StatusRequest statusRequest= StatusRequest.none;

  AppServices appServices = Get.find();


  @override
  checkCode(String verificationCode) async {
    statusRequest = StatusRequest.loading;
     update();
     var response = await verfiyCodeSignUpData.postdata(
      verificationCode, 
      "${await appServices.getToken()}"
    );
    print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if(statusRequest == StatusRequest.success){
        if(response["message"] == "OTP verified successfully"){
          goToSuccessSignUp();
        }
        else{
          InvalidCredentialsWarning warning = InvalidCredentialsWarning(
              "INVALID CODE \n Please try again.");
          warning.warningDialog();
        }
      }
     update();
      
  }

    @override
  goToSuccessSignUp() {
    Get.offAllNamed(AppRoute.successSignup);
  }

  @override
  void onInit() {
    super.onInit();
  }

}