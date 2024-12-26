import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

translateDatabase(clumnEn, columnAr){
  AppServices appServices = Get.find();
  if(appServices.sharedPreference.getString("language") == "en"){
    return clumnEn;
  }
  else {
    return columnAr;
  }
}