import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/signup_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custom_buttonauth.dart';
import 'package:frontend/view/widget/auth/custom_text_body_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_form_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_title_auth.dart';
import 'package:frontend/view/widget/auth/textsignup.dart';
import 'package:get/get.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SignUpControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container( 
        color: Colors.black,
        child: GetBuilder<SignUpControllerImp>(
          builder: (controller) => 
            HandlingDataRequest(statusRequest: controller.statusRequest, 
              widget: Container(
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                child: Form(
                  key: controller.formsate,
                  child: ListView(children: [
                    const SizedBox(height: 20),
                    CustomTextTitleAuth(text: "signup1".tr),
                    const SizedBox(height: 10),
                    CustomTextBodyAuth(text: "signup2".tr),
                    const SizedBox(height: 15),
                    //first name
                    CustomTextFormAuth(
                      valid: (val){
                        return validInput(val!, 2, 30, "first name");
                      },
                      mycontroller: controller.firstName,
                      type: "name",
                      hinttext: "signup8".tr,
                      iconData: Icons.account_circle_outlined,
                      labeltext: "signup9".tr,
                    ),
                    //last name
                    CustomTextFormAuth(
                      valid: (val){
                        return validInput(val!, 2, 30, "last name");
                      },
                      mycontroller: controller.lastName,
                      type: "name",
                      hinttext: "signup10".tr,
                      iconData: Icons.account_circle_outlined,
                      labeltext: "signup11".tr,
                    ),
                    //email
                    CustomTextFormAuth(
                      valid: (val){
                        return validInput(val!, 5, 255, "email");
                      },
                      mycontroller: controller.email,
                      type: "email",
                      hinttext: "login12".tr,
                      iconData: Icons.email_outlined,
                      labeltext: "login11".tr, 
                    ),
                    //phone number
                    CustomTextFormAuth(
                      valid: (val){
                        return validInput(val!, 7, 12, "phone number");
                      },
                      mycontroller: controller.phone,
                      type: "phone",
                      hinttext: "login4".tr,
                      iconData: Icons.phone,
                      labeltext: "login3".tr, 
                    ),
                    //password
                    GetBuilder<SignUpControllerImp>(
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
            ),),),
      )
    );
  }
}
