import 'package:flutter/material.dart';
import 'package:frontend/controller/homscreen_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/datasource/static/static.dart';
import 'package:frontend/view/widget/home/custom_bottomappbar_home.dart';
import 'package:get/get.dart';

class Homscreen extends StatelessWidget{
  const Homscreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeScreenControllerImp());
    return GetBuilder<HomeScreenControllerImp>(
      builder: (controller) => Scaffold(
        backgroundColor: AppColor.background,
        floatingActionButton: FloatingActionButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          backgroundColor: AppColor.primaryColor,
          onPressed: (){},
          child: const Icon(
            Icons.shopping_basket_outlined, 
            color: AppColor.white,
            size: 30,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: const CustomBottomAppBarHome(),
        body: bottomAppBarList.elementAt(controller.currentPage).widget,
      ),
    );    
  }

}