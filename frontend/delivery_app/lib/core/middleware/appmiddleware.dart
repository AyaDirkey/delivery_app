import 'package:flutter/material.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

class AppMiddleware extends GetMiddleware{
  @override
  int? get priority => 1;
  
  AppServices appServices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    /*if (appServices.sharedPreference.getString("step") == "2") {
      return const RouteSettings(name: AppRoute.homePage);
    }*/
    if (appServices.sharedPreference.getString("step") == "1") {
      return const RouteSettings(name: AppRoute.login);
    }
    return null;
  }
}