import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword/forgetpassword_controller.dart'; 
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custom_buttonauth.dart';
import 'package:frontend/view/widget/auth/custom_textbodyauth.dart';
import 'package:frontend/view/widget/auth/custom_text_form_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_title_auth.dart';
import 'package:get/get.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    ForgetPasswordControllerImp controller =
        Get.put(ForgetPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container(
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        child: ListView(children: [
          const SizedBox(height: 20),
            CustomTextTitleAuth(text: "Recover Your Account".tr),
          const SizedBox(height: 10),
            CustomTextBodyAuth(
              text:
                  "please Enter Your Phone Number To Recive A verification code".tr),
          const SizedBox(height: 15),
          CustomTextFormAuth(
            valid: (val){
              
            },
            mycontroller: controller.phone,
            hinttext: "Enter your phone number".tr,
            iconData: Icons.phone_outlined,
            labeltext: "Phone Number".tr,
            // mycontroller: ,
          ),
          CustomButtomAuth(text: "Send Verification Code".tr, onPressed: () {
            controller.goToVerfiyCode() ; 
          }),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }
}
