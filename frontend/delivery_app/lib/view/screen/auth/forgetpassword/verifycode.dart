import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/verifycode_controller.dart'; 
import 'package:frontend/view/widget/auth/customappbar.dart';
import 'package:frontend/view/widget/auth/custombuttonauth.dart'; 
import 'package:frontend/view/widget/auth/customtextbodyauth.dart'; 
import 'package:frontend/view/widget/auth/customtexttitleauth.dart'; 
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

class VerfiyCode extends StatelessWidget {
  const VerfiyCode({super.key}); 

  @override
  Widget build(BuildContext context) {
    VerifyCodeControllerImp controller =
        Get.put(VerifyCodeControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container(
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        child: ListView(children: [
          const SizedBox(height: 20),
            CustomTextTitleAuth(text: "OTP Verification".tr),
          const SizedBox(height: 10),
            CustomTextBodyAuth(
              text:
                  "Enter the OTP sent to your phone number".tr),
          const SizedBox(height: 15),
            OtpTextField(
              
                fieldWidth: 50.0,
                borderRadius: BorderRadius.circular(20),
                numberOfFields: 4,
                borderColor:const Color.fromARGB(255, 112, 101, 138),
                //set to true to show as box or false to show as dash
                showFieldAsBox: true,
                //runs when a code is typed in
                onCodeChanged: (String code) {
                  //handle validation or checks here
                },
                //runs when every textfield is filled
                onSubmit: (String verificationCode) {
                     controller.goToResetPassword() ; 
                }, // end onSubmit
              ), 
          const SizedBox(height: 40),
          CustomButtomAuth(text: "Verfiy & Continue".tr, onPressed: () {
            controller.goToHomePage() ; 
          }),
        ]),
      ),
    );
  }
}