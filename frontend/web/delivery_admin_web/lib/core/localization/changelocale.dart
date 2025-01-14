import 'dart:ui';

import 'package:delivery_admin_web/core/constant/apptheme.dart';
import 'package:delivery_admin_web/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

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
  
  @override
  void onInit() {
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