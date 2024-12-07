import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

class HomePageController extends GetxController {

}

class HomePageControllerImp extends HomePageController {

  AppServices appServices = Get.find();

  String? firstName;
  int? id;

  initialData(){
    firstName = appServices.sharedPreference.getString("firstName");
    id = appServices.sharedPreference.getInt("userId");
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

}