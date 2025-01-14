import 'package:delivery_admin_web/controller/homescreen_controller.dart';
import 'package:delivery_admin_web/core/constant/color.dart';
import 'package:delivery_admin_web/view/widget/custom_sidebar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    HomeScreenControllerImp controller = Get.put(HomeScreenControllerImp()); 
    return Scaffold(
        backgroundColor: AppColor.background,
        appBar: const CustomSidebar(),
        body: Container());
  }
}
