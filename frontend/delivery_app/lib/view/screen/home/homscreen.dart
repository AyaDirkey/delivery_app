import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/favorite_controller.dart';
import 'package:frontend/controller/homscreen_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/custom_bottomappbar_home.dart';
import 'package:frontend/view/widget/home/custom_buttomappbar_driver.dart';
import 'package:frontend/view/widget/home/custom_floating_action_button.dart';
import 'package:get/get.dart';

class Homscreen extends StatelessWidget {
  const Homscreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeScreenControllerImp controller = Get.put(HomeScreenControllerImp()); 
    if (!controller.isDriver!) {
      Get.put(FavoriteControllerImp());
    }
    return GetBuilder<HomeScreenControllerImp>(
      builder: (controller) => Scaffold(
        backgroundColor: AppColor.background,
        floatingActionButton:
            controller.isDriver! ? null : const CustomFloatingActionButton(),
        floatingActionButtonLocation: controller.isDriver!
            ? null
            : FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: controller.isDriver!
            ? const CustomButtomappbarDriver()
            : const CustomBottomAppBarHome(),
        body: controller.bottomAppBarList
            .elementAt(controller.currentPage)
            .widget,
      ),
    );
  }
}
