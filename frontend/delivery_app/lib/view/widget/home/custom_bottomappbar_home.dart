import 'package:flutter/material.dart';
import 'package:frontend/controller/homscreen_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/custom_button_bottomappbar.dart';
import 'package:get/get.dart';

class CustomBottomAppBarHome extends StatelessWidget{
  const CustomBottomAppBarHome({super.key});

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
            controller.bottomAppBarList.length + 1, 
            (index) {
            int i = index > 2 ? index - 1 : index;
            return index == 2 ? 
              const Spacer() 
              : CustomButtonBottomAppbar(
                textButton: controller.bottomAppBarList[i].title!,
                iconButton: controller.currentPage == i 
                  ? controller.bottomAppBarList[i].selectedIcon!
                  : controller.bottomAppBarList[i].icon!,
                onPressed: (){
                  controller.changePage(i);
                },
                active: controller.currentPage == i ? true: false,
              );
              }),
          ],),
      ),
    );
  }

}