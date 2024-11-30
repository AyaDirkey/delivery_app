import 'package:frontend/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class VerifyCodeController extends GetxController {
  checkCode();
  goNextPage();
  setNextPage(String nextpage);
}

class VerifyCodeControllerImp extends VerifyCodeController {  

  late String verifycode  ; 

  String? nextpage;

  @override
  checkCode() {}

    @override
  goNextPage() {
    if(nextpage == AppRoute.homePage){
      Get.offNamed(AppRoute.homePage);
    }
    else if (nextpage == AppRoute.resetPassword){
    Get.offNamed(AppRoute.resetPassword);
    }
  }

  @override
  setNextPage(String nextpage){
    this.nextpage = nextpage;
    update();
  }

}