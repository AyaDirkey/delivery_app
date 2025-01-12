import 'dart:convert';

import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/auth/logout.dart';
import 'package:frontend/data/model/location_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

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
  LogoutData logoutData = LogoutData(Get.find());
  StatusRequest statusRequest = StatusRequest.none;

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
  initialData() async {
    firstName = appServices.sharedPreference.getString("first_name");
    lastName = appServices.sharedPreference.getString("last_name");
    profilePicture = appServices.sharedPreference.getString("image");
    phoneNumber = appServices.sharedPreference.getString("number");
    email = appServices.sharedPreference.getString("email");
    String? location = appServices.sharedPreference.getString("location");
    if (location != null) {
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
  goToLanguagePage() {
    Get.toNamed(AppRoute.languagePage);
  }

  @override
  logout() async {
    // statusRequest = StatusRequest.loading;
    // update();
    // var response = await logoutData.postdata("${await appServices.getToken()}");

    // developer.log("=============================== Controller $response ");
    // developer.log("=============================== Controller ${await appServices.getToken()} ");
    // statusRequest = handlingData(response);
    // if (statusRequest == StatusRequest.success) {
    //   if(response["status"] == 200){
    //     String? sharedpreflang =
    //         appServices.sharedPreference.getString("language");
    //     appServices.sharedPreference.clear();
    //     appServices.sharedPreference.setString("language", sharedpreflang!);
    //     appServices.sharedPreference.setString("step", "1");
    //     Get.offAllNamed(AppRoute.login);
    //   }
    //   else{
    //     statusRequest = StatusRequest.failure;
    //   }
    // }
    String? sharedpreflang =
            appServices.sharedPreference.getString("language");
        appServices.sharedPreference.clear();
        appServices.sharedPreference.setString("language", sharedpreflang!);
        appServices.sharedPreference.setString("step", "1");
        Get.offAllNamed(AppRoute.login);
  }

  @override
  goToEditAccountPage() async {
    var result = await Get.toNamed(AppRoute.editAcountPage, arguments: {
      "profilePicture": profilePicture,
      "firstName": firstName,
      "lastName": lastName,
      "locationModel": locationModel
    });
    if (result != null) {
      initialData();
    }
    update();
  }
}
