import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword/resetpassword_controller.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custom_buttonauth.dart';
import 'package:frontend/view/widget/auth/custom_textbodyauth.dart';
import 'package:frontend/view/widget/auth/custom_text_form_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_title_auth.dart';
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
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        child: ListView(children: [
          const SizedBox(height: 20),
          CustomTextTitleAuth(text: "Reset Password".tr),
          const SizedBox(height: 10),
          CustomTextBodyAuth(text: "Please Enter Your New Password".tr),
          const SizedBox(height: 15),
          CustomTextFormAuth(
            valid: (val){
              
            },
            mycontroller: controller.password,
            hinttext: "Enter your password".tr,
            iconData: Icons.lock_outline,
            labeltext: "Password".tr,
            // mycontroller: ,
          ),
          CustomTextFormAuth(
            valid: (val){
              
            },
            mycontroller: controller.password,
            hinttext: "Re enter your password".tr,
            iconData: Icons.lock_outline,
            labeltext: "Password".tr,
            // mycontroller: ,
          ),
          CustomButtomAuth(
              text: "Confirm".tr,
              onPressed: () {
                controller.goToSuccessResetPassword();
              }),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }
}
