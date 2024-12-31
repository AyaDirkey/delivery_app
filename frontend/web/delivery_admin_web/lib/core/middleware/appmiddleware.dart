import 'package:delivery_admin_web/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/src/routes/route_middleware.dart';

class AppMiddleware extends GetMiddleware{
  @override
  int? get priority => 1;
  
  AppServices appServices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    if (appServices.sharedPreference.getString("step") == "1") {
      // return const RouteSettings(name: AppRoute.homepage);
    }
    return null;
  }
}