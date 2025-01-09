import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword/resetpassword_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/core/shared/custom_button.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custom_text_body_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_form_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_title_auth.dart';
import 'package:get/get.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
      Get.put(ResetPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container(
        color: AppColor.background,
        child: GetBuilder<ResetPasswordControllerImp>(
          builder: (controller) =>HandlingDataRequest(statusRequest: controller.statusRequest,
            widget: Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              child: Form(
                key: controller.formsate,
                child: ListView(children: [
                  const SizedBox(height: 20),
                  CustomTextTitleAuth(text: "forgotpass4".tr),
                  const SizedBox(height: 10),
                  CustomTextBodyAuth(text: "forgotpass5".tr),
                  const SizedBox(height: 15),
                  //password
                  GetBuilder<ResetPasswordControllerImp>(
                    builder: (controller) =>
                      CustomTextFormAuth(
                        valid: (val){
                          return validInput(val!, 8, 30, "password");
                        },
                        mycontroller: controller.password,
                        type: "password",
                        obscureText: controller.isShowPassword,
                        onTapIcon: (){
                          controller.showPassword();
                        },
                        hinttext: "login6".trArgs(),
                        iconData: Icons.lock_outline,
                        labeltext: "login5".trArgs(),
                        // mycontroller: ,
                      )
                  ),
                  CustomButton(
                      text: "forgotpass6".tr,
                      isDisabled: false,
                      onPressed: () {
                        controller.resetpassword();
                      }),
                  const SizedBox(height: 40),
                ]),
              ),
        ))),
      )
    );
  }
}
