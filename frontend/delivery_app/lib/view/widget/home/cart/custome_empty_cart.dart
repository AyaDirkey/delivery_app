import 'package:flutter/material.dart';
import 'package:frontend/controller/cartpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class CustomeEmptyCart extends GetView<CartpageControllerImp> {
  const CustomeEmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: AppColor.background,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.black.withOpacity(0.4),
                    offset: const Offset(0, 2),
                    blurRadius: 5,
                    spreadRadius: 2,
                  )
                ] // Border color
                ),
            child: const Icon(
              Icons.shopping_basket_outlined,
              size: 30,
              color: AppColor.gray,
            ),
          ),
          Text(
            "cart2".tr,
            style: Theme. of(context).textTheme.bodyLarge,
          ),
          InkWell(
            onTap: () {
              controller.goToHomePage();
            },
            child: Text(
              "cart3".tr,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColor.primaryColor, fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }
}
