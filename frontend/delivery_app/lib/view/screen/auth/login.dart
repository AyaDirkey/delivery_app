import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/login_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custom_buttonauth.dart';
import 'package:frontend/view/widget/auth/custom_text_body_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_form_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_title_auth.dart';
import 'package:frontend/view/widget/auth/textsignup.dart';
import 'package:get/get.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginControllerImp());
    return  Scaffold(
      backgroundColor: AppColor.black,
      appBar: const CustomAppBar(),
      body: GetBuilder<LoginControllerImp>(
        builder: (controller) => HandlingDataRequest(statusRequest: controller.statusRequest,
          widget: Container(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
            child: Form(
              key: controller.formsate,
              child: ListView(children: [
                //const LogoAuth(),
                const SizedBox(height: 20),
                CustomTextTitleAuth(text: "login1".tr),
                const SizedBox(height: 10),
                CustomTextBodyAuth(
                  text:
                      "login2".trArgs()),
                const SizedBox(height: 15),

                Container(
                  color: AppColor.primaryColor,
                  height: 30,
                  width: 20,
                  child: Column(
                    children: [
                      TextButton(
                        onPressed: onPressed, 
                        child: child
                      )

                    ],
                  ),
                ),
                const SizedBox(height: 15),

                //phone number 
                CustomTextFormAuth(
                  valid: (val){
                    return validInput(val!, 7, 15, "phone number");
                  },
                  mycontroller: controller.phone,
                  type: "phone",
                  hinttext: "login4".trArgs(),
                  iconData: Icons.phone_outlined,
                  labeltext: "login3".trArgs(),
                ),
                //password
                GetBuilder<LoginControllerImp>(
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
                InkWell(
                  onTap: () {
                    controller.goToForgetPassword();
                  },
                  child: Text(
                    "login8".trArgs(),
                    textAlign: TextAlign.right,
                     style: const TextStyle(
                    color: Colors.red, 
                   ),
                  ),
                ),
                CustomButtomAuth(
                  text: "login7".trArgs(), 
                  onPressed: () {
                    controller.login();
                  }),
                const SizedBox(height: 40),
                CustomTextSignUpOrSignIn(
                  textone: "login9".trArgs(),
                  texttwo: "login10".trArgs(),
                  onTap: () {
                    controller.goToSignUp();
                  },
                )
              ]),
            ),
          ),
      ),
      ));
  }
}