import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/signup_controller.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custom_buttonauth.dart';
import 'package:frontend/view/widget/auth/custom_textbodyauth.dart';
import 'package:frontend/view/widget/auth/custom_text_form_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_title_auth.dart';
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
          CustomTextTitleAuth(text: "signup1".tr),
          const SizedBox(height: 10),
          CustomTextBodyAuth(text: "signup2".tr),
          const SizedBox(height: 15),
          CustomTextFormAuth(
            valid: (val){

            },
            mycontroller: controller.firstName,
            hinttext: "signup8".tr,
            iconData: Icons.account_circle,
            labeltext: "signup9".tr,
            // mycontroller: ,
          ),
          CustomTextFormAuth(
            valid: (val){
              
            },
            mycontroller: controller.lastName,
            hinttext: "signup10".tr,
            iconData: Icons.account_circle,
            labeltext: "signup11".tr,
            // mycontroller: ,
          ),
          CustomTextFormAuth(
            valid: (val){
              
            },
            mycontroller: controller.phone,
            hinttext: "login4".tr,
            iconData: Icons.phone,
            labeltext: "login3".tr, 
            // mycontroller: ,
          ),
          CustomTextFormAuth(
            valid: (val){
              
            },
            mycontroller: controller.password,
            hinttext: "login6".tr,
            iconData: Icons.lock_outlined,
            labeltext: "login5".tr,
            // mycontroller: ,
          ),
          /*CustomTextFormAuth(
            mycontroller: controller.confirmPassword,
            hinttext: "signup3".tr,
            iconData: Icons.lock_outline,
            labeltext: "signup4".tr,
            // mycontroller: ,
          ),*/
          CustomButtomAuth(
              text: "signup5".tr,
              onPressed: () {
                controller.signUp();
              }), 
          const SizedBox(height: 40),
          CustomTextSignUpOrSignIn(
            textone: "signup6".tr,
            texttwo: "signup7".tr,
            onTap: () {
              controller.goToSignIn();
            },
          ),
        ]),
      ),
    );
  }
}
