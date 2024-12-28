import 'package:flutter/material.dart';
import 'package:frontend/controller/floating_action_button_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:get/get.dart';

class CustomFloatingActionButton extends StatelessWidget{
  const CustomFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FloatingActionButtonControllerImp());
    return GetBuilder<FloatingActionButtonControllerImp>(
      builder: (controller) {
        return Stack(
          children: [
            FloatingActionButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              backgroundColor: AppColor.primaryColor,
              onPressed: (){
                Get.toNamed(AppRoute.cartPage);
              },
              child: const Icon(
                Icons.shopping_basket_outlined, 
                color: AppColor.white,
                size: 30,
              ),
            ),
            Visibility(
              visible: controller.productsCount > 0,
              child: Positioned(
                  right: 1,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.black.withOpacity(0.2),
                          offset: const Offset(2, 2),
                          blurRadius: 1
                        )
                      ],
                      color: AppColor.white
                    ),
                    child: Center(
                      child: Text(
                        "${controller.productsCount}",
                        style: const TextStyle(
                          color: AppColor.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  )
                ),
            ),
          ],
        );
      }
    );
  }
}