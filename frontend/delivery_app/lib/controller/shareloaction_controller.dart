import 'package:frontend/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class ShareloactionController extends GetxController {
  next();
}

class ShareloactionControllerImp extends ShareloactionController {
  @override
  next() {
    Get.offAllNamed(AppRoute.login);
    
  }
}