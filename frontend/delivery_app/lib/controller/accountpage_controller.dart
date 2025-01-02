import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

abstract class AccountPageController extends GetxController {
  initialData();
  changeLocationExpanded();
  String getLang();
  goToLanguagePage();
  logout();
  goToEditAccountPage();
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
  changeLocationExpanded() {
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

  @override
  String getLang() {
    String? sharedpreflang = appServices.sharedPreference.getString("language");
    if (sharedpreflang! == "en") {
      return "English";
    } else if (sharedpreflang == "ar") {
      return "العربية";
    }
    return "";
  }

  @override
  goToLanguagePage() {
    Get.toNamed(AppRoute.languagePage);
  }

  @override
  logout() {
    String? sharedpreflang = appServices.sharedPreference.getString("language");
    int? userid = appServices.sharedPreference.getInt("user_id");
    FirebaseMessaging.instance.subscribeToTopic("users");
    FirebaseMessaging.instance.subscribeToTopic("users$userid");
    appServices.sharedPreference.clear();
    appServices.sharedPreference.setString("language", sharedpreflang!);
    appServices.sharedPreference.setString("step", "1");
    Get.offAllNamed(AppRoute.login);
  }
  
  @override
  goToEditAccountPage() {
    Get.toNamed(AppRoute.editAcountPage);
  }
}
