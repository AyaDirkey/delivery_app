import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword/forgetpassword_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/functions/valid_input.dart'; 
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custom_buttonauth.dart';
import 'package:frontend/view/widget/auth/custom_text_body_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_form_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_title_auth.dart';
import 'package:get/get.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ForgetPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container(
       color: Colors.black,
        child: GetBuilder<ForgetPasswordControllerImp>(
          builder: (controller) =>HandlingDataRequest(statusRequest: controller.statusRequest,
            widget: Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              child: Form(  
                key: controller.formsate,
                child: ListView(children: [
                  const SizedBox(height: 20),
                    CustomTextTitleAuth(text: "Recover Your Account".tr),
                  const SizedBox(height: 10),
                    CustomTextBodyAuth(
                      text:
                          "Please Enter Your Email Address To Recive A verification code".tr),
                  const SizedBox(height: 15),
                  CustomTextFormAuth(
                    valid: (val){
                      return validInput(val!, 5, 255, "email");
                    },
                    mycontroller: controller.email,
                    type: "email",
                    hinttext: "login12".tr,
                    iconData: Icons.email_outlined,
                    labeltext: "login11".tr,
                    // mycontroller: ,
                  ),
                  CustomButtomAuth(text: "Send Verification Code".tr, onPressed: () {
                    controller.checkphone() ; 
                  }),
                  const SizedBox(height: 40),
                ]),
              ),
            ),
          )
        ),
      ),
    );
  }
}
