import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

warningDialog(String text) {
    return Get.defaultDialog(
        backgroundColor: AppColor.background,
        titleStyle: const TextStyle(
            color: AppColor.primaryColor, fontWeight: FontWeight.bold),
        middleTextStyle: const TextStyle(color: AppColor.gray),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        confirm: Container(
          height: 40,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.center,
                  colors: [
                    AppColor.redColor,
                    AppColor.primaryColor,
                  ])),
          margin: const EdgeInsets.only(bottom: 20),
          child: MaterialButton(
              child: const Text(
                "Confirm",
                style: TextStyle(color: AppColor.white, fontSize: 20),
              ),
              onPressed: () {
                Get.back();
              }),
        ),
        title: "warning",
        middleText: text); 
  }

confirmDialog(String text, void Function()? onConfirm){
  Get.defaultDialog(
                    backgroundColor: AppColor.background,
                    titleStyle: const TextStyle(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.bold),
                    middleTextStyle: const TextStyle(color: AppColor.gray),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    buttonColor: AppColor.primaryColor,
                    onConfirm: onConfirm,
                    cancelTextColor: AppColor.primaryColor,
                    textCancel: "cancel".tr,
                    textConfirm: "confirm".tr,
                    title: "warning".tr,
                    middleText: "hp14".tr);
              }
}