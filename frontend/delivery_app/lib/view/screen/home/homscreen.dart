import 'package:flutter/material.dart';
import 'package:frontend/controller/favorite_controller.dart';
import 'package:frontend/controller/homscreen_controller.dart';
import 'package:frontend/controller/orderspage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/custom_bottomappbar_home.dart';
import 'package:frontend/view/widget/home/custom_floating_action_button.dart';
import 'package:get/get.dart';

class Homscreen extends StatelessWidget{
  const Homscreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeScreenControllerImp());
    Get.put(FavoriteControllerImp());
    Get.put(OrdersPageControllerImp());
    return GetBuilder<HomeScreenControllerImp>(
      builder: (controller) => Scaffold(
        backgroundColor: AppColor.background,
        floatingActionButton: const CustomFloatingActionButton(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: const CustomBottomAppBarHome(),
        body: controller.bottomAppBarList.elementAt(controller.currentPage).widget,
      ),
    );    
  }

}