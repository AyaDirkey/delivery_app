import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword_controller.dart'; 
import 'package:frontend/core/constant/color.dart';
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
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.redColor,
        elevation: 0.0,
        title: Text('App Name'.tr,
            style: Theme.of(context)
                .textTheme
                .headlineLarge!
                .copyWith(color: AppColor.white)),
      ),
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
            hinttext: "+963-".tr,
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
