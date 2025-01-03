import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/model/location_model.dart';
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
  LocationModel? locationModel;

  bool isLocationExpanded = false;

  @override
  changeLocationExpanded() {
    isLocationExpanded = !isLocationExpanded;
    update();
  }

  @override
  initialData() async{
    firstName = appServices.sharedPreference.getString("first_name");
    lastName = appServices.sharedPreference.getString("last_name");
    profilePicture = appServices.sharedPreference.getString("profile_picture");
    phoneNumber = appServices.sharedPreference.getString("number");
    email = appServices.sharedPreference.getString("email");
    String? location = appServices.sharedPreference.getString("location");
    if(location != null){
      Map locationjson = jsonDecode(location);
      locationModel = LocationModel.fromJson(locationjson);
   }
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
  goToLanguagePage(){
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
  goToEditAccountPage() async{
    var result = await Get.toNamed(AppRoute.editAcountPage, arguments: {
      "profilePicture": profilePicture,
      "firstName": firstName,
      "lastName": lastName,
      "locationModel": locationModel
    });
    if(result != null){
      initialData();
    }
    update();
  }
}
