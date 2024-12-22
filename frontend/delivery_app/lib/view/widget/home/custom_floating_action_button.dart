import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:get/get.dart';

class CustomFloatingActionButton extends StatelessWidget{
  const CustomFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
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
          visible: false,
          child: Positioned(
              right: 1,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColor.gray,
                      offset: Offset(2, 2),
                      blurRadius: 1
                    )
                  ],
                  color: AppColor.white
                ),
                child: const Center(
                  child: Text(
                    "2",
                    style: TextStyle(
                      color: AppColor.background,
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
}