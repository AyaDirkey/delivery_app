import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword_controller.dart'; 
import 'package:frontend/view/widget/auth/customappbar.dart';
import 'package:frontend/view/widget/auth/custombuttonauth.dart';
import 'package:frontend/view/widget/auth/customtextbodyauth.dart';
import 'package:frontend/view/widget/auth/customtextformauth.dart';
import 'package:frontend/view/widget/auth/customtexttitleauth.dart';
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
          CustonTextFormAuth(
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
