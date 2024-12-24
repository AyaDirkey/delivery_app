import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

abstract class AccountPageController extends GetxController{
  initialData();
  changeLocationExpanded();
}

class AccountpageControllerImp extends AccountPageController {

  AppServices appServices = Get.find();

  String? firstName;
  String? lastName;
  String? profilePicture;
  String? phoneNumber;
  String? email;
  String? city;
  String? street;

  bool? isLocationExpanded;

  @override
  changeLocationExpanded(){
      isLocationExpanded = !isLocationExpanded!;
      update();
  }
  
  @override
  initialData() {
    firstName = appServices.sharedPreference.getString("first_name");
    lastName = appServices.sharedPreference.getString("last_name");
    profilePicture = appServices.sharedPreference.getString("profile_picture");
    phoneNumber = appServices.sharedPreference.getString("number");
    email = appServices.sharedPreference.getString("email");
    isLocationExpanded = false;
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

}