import 'package:flutter/material.dart';
import 'package:frontend/controller/homscreen_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/custom_button_bottomappbar.dart';
import 'package:get/get.dart';

class CustomButtomappbarDriver extends StatelessWidget{
  const CustomButtomappbarDriver({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenControllerImp>(
      builder: (controller) => BottomAppBar(
        shadowColor: AppColor.background,
        color: AppColor.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: Row (children: [
          ...List.generate(
            controller.bottomAppBarList.length, 
            (index) {
            return CustomButtonBottomAppbar(
                textButton: controller.bottomAppBarList[index].title!,
                iconButton: controller.currentPage == index 
                  ? controller.bottomAppBarList[index].selectedIcon!
                  : controller.bottomAppBarList[index].icon!,
                onPressed: (){
                  controller.changePage(index);
                },
                active: controller.currentPage == index ? true: false,
              );
              }),
          ],),
      ),
    );
  }

}