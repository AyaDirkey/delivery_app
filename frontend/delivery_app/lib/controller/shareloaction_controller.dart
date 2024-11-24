import 'package:frontend/core/constant/routes.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

abstract class ShareloactionController extends GetxController {
  next();
}

class ShareloactionControllerImp extends ShareloactionController {
  @override
  next() {
    Get.offAllNamed(AppRoute.login);
    
  }
}