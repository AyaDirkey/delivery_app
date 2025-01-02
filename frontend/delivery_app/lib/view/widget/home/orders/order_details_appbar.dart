import 'package:flutter/material.dart';
import 'package:frontend/controller/cartpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/warning_dialog.dart';
import 'package:get/get.dart';

class OrderDetailsAppbar extends GetView<CartpageControllerImp> implements PreferredSizeWidget{
  const OrderDetailsAppbar({super.key});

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
              ))
        ],
        backgroundColor: AppColor.background,
        foregroundColor: AppColor.primaryColor,
        centerTitle: true,
        title: Text("Order Details".tr),
        titleTextStyle: Theme.of(context).textTheme.titleLarge);
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
