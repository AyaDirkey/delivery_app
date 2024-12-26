import 'package:flutter/material.dart';
import 'package:frontend/controller/cartpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class CustomeCartAppbar extends GetView<CartpageControllerImp> implements PreferredSizeWidget{
  const CustomeCartAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
        actions: [
          IconButton(
              onPressed: () {
                Get.defaultDialog(
                    backgroundColor: AppColor.background,
                    titleStyle: const TextStyle(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.bold),
                    middleTextStyle: const TextStyle(color: AppColor.gray),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    buttonColor: AppColor.primaryColor,
                    onConfirm: () {
                      controller.clearCart();
                      Get.back();
                    },
                    cancelTextColor: AppColor.primaryColor,
                    textCancel: "cancel".tr,
                    textConfirm: "confirm".tr,
                    title: "warning".tr,
                    middleText: "hp14".tr);
              },
              icon: const Icon(
                Icons.delete_outline,
                size: 30,
              ))
        ],
        backgroundColor: AppColor.background,
        foregroundColor: AppColor.primaryColor,
        centerTitle: true,
        title: Text("hp11".tr),
        titleTextStyle: Theme.of(context).textTheme.titleLarge);
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
