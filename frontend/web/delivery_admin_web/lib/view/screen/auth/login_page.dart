import 'package:delivery_admin_web/controller/login_controller.dart';
import 'package:delivery_admin_web/core/constant/color.dart';
import 'package:delivery_admin_web/core/functions/valid_input.dart';
import 'package:delivery_admin_web/core/shared/box_shadow.dart';
import 'package:delivery_admin_web/core/shared/custom_button.dart';
import 'package:delivery_admin_web/view/widget/auth/custom_text_form_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginControllerImp());
    return Scaffold(
      backgroundColor: AppColor.background,
      body: GetBuilder<LoginControllerImp>(
          builder: (controller) => Form(
              key: controller.formsate,
              child: Center(
                child: Container(
                  width: 400,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColor.tileColor,
                      boxShadow: [appBoxShadow()]),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "login1".tr,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      //login method
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                              onTap: () {
                                controller.changeLoginMethod("phone");
                              },
                              child: Text(
                                "login10".tr,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        color: controller.loginMethod == "phone"
                                            ? AppColor.primaryColor
                                            : AppColor.gray),
                              )),
                          const Text(" | "),
                          InkWell(
                              onTap: () {
                                controller.changeLoginMethod("email");
                              },
                              child: Text(
                                "login8".tr,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        color: controller.loginMethod == "email"
                                            ? AppColor.primaryColor
                                            : AppColor.gray),
                              )),
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      controller.loginMethod == "phone"
                          //phone number
                          ? CustomTextFormAuth(
                              valid: (val) {
                                return validInput(val!, 7, 15, "phone number");
                              },
                              mycontroller: controller.phone,
                              type: "phone",
                              hinttext: "login4".trArgs(),
                              iconData: Icons.phone_outlined,
                              labeltext: "login3".trArgs(),
                            )
                          : CustomTextFormAuth(
                              valid: (val) {
                                return validInput(val!, 5, 255, "email");
                              },
                              mycontroller: controller.email,
                              type: "email",
                              hinttext: "login9".tr,
                              iconData: Icons.email_outlined,
                              labeltext: "login8".tr,
                            ),
                      //password
                      CustomTextFormAuth(
                        valid: (val) {
                          return validInput(val!, 8, 30, "password");
                        },
                        mycontroller: controller.password,
                        type: "password",
                        obscureText: controller.isShowPassword,
                        onTapIcon: () {
                          controller.showPassword();
                        },
                        hinttext: "login6".trArgs(),
                        iconData: Icons.lock_outline,
                        labeltext: "login5".trArgs(),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      SizedBox(
                        width: Get.width,
                        height: 50,
                        child: CustomButton(
                            text: "login7".trArgs(),
                            isDisabled: false,
                            onPressed: () {
                              controller.login();
                            },
                            padding: 15),
                      ),
                      if(controller.warningMessage != null)
                      Text(
                        controller.warningMessage!,
              
                      )
                    ],
                  ),
                ),
              ))),
    );
  }
}
