import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/cartpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:get/get.dart';

class CustomeCartAppbar extends GetView<CartpageControllerImp> implements PreferredSizeWidget{
  const CustomeCartAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
        actions: [
          IconButton(
              onPressed: () {
                confirmDialog("cart4", () {
                      controller.clearCart();
                      Get.back();
                    },);
              },
              icon: const Icon(
                Icons.delete_outline,
                size: 30,
                color: AppColor.primaryColor,
              ))
        ],
        backgroundColor: AppColor.background,
        foregroundColor: AppColor.gray,
        centerTitle: true,
        title: Text("cart1".tr),
        titleTextStyle: Theme.of(context).textTheme.titleLarge);
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
