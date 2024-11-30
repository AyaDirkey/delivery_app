import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/signup_controller.dart';
import 'package:frontend/view/widget/auth/customappbar.dart';
import 'package:frontend/view/widget/auth/custombuttonauth.dart';
import 'package:frontend/view/widget/auth/customtextbodyauth.dart';
import 'package:frontend/view/widget/auth/customtextformauth.dart';
import 'package:frontend/view/widget/auth/customtexttitleauth.dart';
import 'package:frontend/view/widget/auth/textsignup.dart';
import 'package:get/get.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    SignUpControllerImp controller = Get.put(SignUpControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container(
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        child: ListView(children: [
          const SizedBox(height: 20),
          CustomTextTitleAuth(text: "Let's get started".tr),
          const SizedBox(height: 10),
          CustomTextBodyAuth(text: "We will send you 4 digit verification code".tr),
          const SizedBox(height: 15),
          CustonTextFormAuth(
            mycontroller: controller.phone,
            hinttext: "Enter your phone number".tr,
            iconData: Icons.phone,
            labeltext: "Phone number".tr, 
            // mycontroller: ,
          ),
          CustonTextFormAuth(
            mycontroller: controller.password,
            hinttext: "Enter your password".tr,
            iconData: Icons.lock_outlined,
            labeltext: "Password".tr,
            // mycontroller: ,
          ),
          CustonTextFormAuth(
            mycontroller: controller.confirmPassword,
            hinttext: "Re enter your password".tr,
            iconData: Icons.lock_outline,
            labeltext: "Confirm password".tr,
            // mycontroller: ,
          ),
          CustomButtomAuth(
              text: "Generate OTP".tr,
              onPressed: () {
                controller.signUp();
              }), 
          const SizedBox(height: 40),
          CustomTextSignUpOrSignIn(
            textone: "Joined us before?".tr,
            texttwo: "Sign In".tr,
            onTap: () {
              controller.goToSignIn();
            },
          ),
        ]),
      ),
    );
  }
}
