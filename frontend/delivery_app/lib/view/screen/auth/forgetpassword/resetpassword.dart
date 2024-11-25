import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/resetpassword_controller.dart';
import 'package:frontend/view/widget/auth/customappbar.dart';
import 'package:frontend/view/widget/auth/custombuttonauth.dart';
import 'package:frontend/view/widget/auth/customtextbodyauth.dart';
import 'package:frontend/view/widget/auth/customtextformauth.dart';
import 'package:frontend/view/widget/auth/customtexttitleauth.dart';
import 'package:get/get.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    ResetPasswordControllerImp controller =
        Get.put(ResetPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        child: ListView(children: [
          const SizedBox(height: 20),
          CustomTextTitleAuth(text: "35".tr),
          const SizedBox(height: 10),
          CustomTextBodyAuth(text: "35".tr),
          const SizedBox(height: 15),
          CustonTextFormAuth(
            mycontroller: controller.password,
            hinttext: "13".tr,
            iconData: Icons.lock_outline,
            labeltext: "19".tr,
            // mycontroller: ,
          ),
          CustonTextFormAuth(
            mycontroller: controller.password,
            hinttext: "Re ${"13".tr}",
            iconData: Icons.lock_outline,
            labeltext: "19".tr,
            // mycontroller: ,
          ),
          CustomButtomAuth(
              text: "33".tr,
              onPressed: () {
                controller.goToSuccessResetPassword();
              }),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }
}
