import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

abstract class SuccessSignupController extends GetxController{
  goToHomePage();
}

class SuccessSignupControllerImp extends SuccessSignupController{
  AppServices appServices = Get.find();

  @override
  goToHomePage() {
    appServices.sharedPreference.setString("step", "2");
    Get.offAllNamed(AppRoute.homePage);
  }
}