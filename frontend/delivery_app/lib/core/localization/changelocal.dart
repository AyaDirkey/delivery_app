import 'dart:ui';

import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

class LocaleController extends GetxController {
  Locale? language;

  AppServices appServices = Get.find();
  changeLang (String langcode){
    Locale locale = Locale(langcode);
    appServices.sharedPreference.setString("language", langcode);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sharedpreflang = appServices.sharedPreference.getString("language");
    if(sharedpreflang == "ar"){
      language = const Locale("ar");
    }
    if(sharedpreflang == "en"){
      language = const Locale("en");
    }
    else {
      language = Locale(Get.deviceLocale!.languageCode);
    }
    super.onInit();
  }
}