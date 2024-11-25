import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class CheckPhoneController extends GetxController {
  checkphone();
  goToHomePage();
}

class CheckPhoneControllerImp extends CheckPhoneController { 
  late TextEditingController phone; 

  @override
  checkphone() {}

  @override
  goToHomePage() {
    Get.offNamed(AppRoute.HomePage);
  }

  @override
  void onInit() { 
    phone = TextEditingController(); 
    super.onInit();
  }

  @override
  void dispose() { 
    phone.dispose(); 
    super.dispose();
  }
}