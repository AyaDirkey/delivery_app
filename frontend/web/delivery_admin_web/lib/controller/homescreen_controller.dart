import 'package:delivery_admin_web/core/services/services.dart';
import 'package:delivery_admin_web/data/model/sidebar_model.dart';
import 'package:delivery_admin_web/view/screen/homepage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeScreenController extends GetxController{
  changePage(int curr);
}

class HomeScreenControllerImp extends HomeScreenController{
  int currentPage = 0;
  AppServices appServices = Get.find();

  List<SidebarModel> appbarList = [
    SidebarModel(
      title: "sb1".tr,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      widget: const HomePage(),
    ),
     SidebarModel(
      title: "sb1".tr,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      widget: const HomePage(),
    ),
     SidebarModel(
      title: "sb1".tr,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      widget: const HomePage(),
    )
  ];

  List isHovering = [false, false, false].obs;

  @override
  changePage(int curr) {
    currentPage = curr;
    update();
  }

}