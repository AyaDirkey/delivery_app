import 'package:flutter/material.dart';
import 'package:frontend/core/constant/apptheme.dart';
import 'package:frontend/core/functions/fcm_config.dart';
import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

class LocaleController extends GetxController {
  Locale? language;

  AppServices appServices = Get.find();

  ThemeData appTheme = themeEnglish;

  changeLang (String langcode){
    Locale locale = Locale(langcode);
    appServices.sharedPreference.setString("language", langcode);
    appTheme = langcode == "ar" ? themeArabic : themeEnglish;
    Get.changeTheme(appTheme);
    Get.updateLocale(locale);
  }

  String getLang(){
    String? sharedpreflang = appServices.sharedPreference.getString("language");
    return sharedpreflang!;
  }
  /*requestPerLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Get.snackbar("تنبيه", "الرجاء تشغيل خدمو تحديد الموقع");
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Get.snackbar("تنبيه", "الرجاء اعطاء صلاحية الموقع للتطبيق");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Get.snackbar("تنبيه", "لا يمكن استعمال التطبيق من دون اللوكيشين");
    }
  }
*/
  
  @override
  void onInit() {
    fcmConfig();
    requestPermissionNotification();
    String? sharedpreflang = appServices.sharedPreference.getString("language");
    if(sharedpreflang == "ar"){
      language = const Locale("ar");
      appTheme = themeArabic;
    }
    else if(sharedpreflang == "en"){
      language = const Locale("en");
      appTheme = themeEnglish;
    }
    else {
      language = Locale(Get.deviceLocale!.languageCode);
      appServices.sharedPreference.setString("language", "$language");
      //language = const Locale("ar");
    }
    super.onInit();
  }
}