import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class InvalidCredentialsWarning {
  final String text;
  InvalidCredentialsWarning(this.text);

  warningDialog() {
    return Get.defaultDialog(
        backgroundColor: const Color.fromARGB(255, 20, 20, 20),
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
}
