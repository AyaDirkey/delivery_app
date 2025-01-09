import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword/forgetpassword_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/core/shared/custom_button.dart'; 
import 'package:frontend/view/widget/auth/custom_appbar.dart';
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
       color: AppColor.background,
        child: GetBuilder<ForgetPasswordControllerImp>(
          builder: (controller) =>HandlingDataRequest(statusRequest: controller.statusRequest,
            widget: Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              child: Form(  
                key: controller.formsate,
                child: ListView(children: [
                  const SizedBox(height: 20),
                    CustomTextTitleAuth(text: "forgotpass1".tr),
                  const SizedBox(height: 10),
                    CustomTextBodyAuth(
                      text:
                          "forgotpass2".tr),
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
                  CustomButton(
                    text: "forgotpass3".tr, 
                    isDisabled: false,
                    onPressed: () {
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
