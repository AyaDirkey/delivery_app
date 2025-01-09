import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/auth/custom_text_body_auth.dart';
import 'package:frontend/view/widget/auth/custom_text_title_auth.dart';
import 'package:frontend/view/widget/auth/textsignup.dart';
import 'package:get/get.dart';

class CustomeVerifypage extends StatelessWidget {
  final void Function(String verificationCode)? onPressed;
  const CustomeVerifypage({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.background,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      child: ListView(children: [
        const SizedBox(height: 20),
        CustomTextTitleAuth(text: "otp1".tr),
        const SizedBox(height: 10),
        CustomTextBodyAuth(text: "otp2".tr),
        const SizedBox(height: 15),
        OtpTextField(
          margin: const EdgeInsets.only(right: 15),
          fieldWidth: 50.0,
          borderRadius: BorderRadius.circular(20),
          numberOfFields: 5,
          borderColor: AppColor.white,
          cursorColor: AppColor.primaryColor,
          focusedBorderColor: AppColor.primaryColor,
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 24
          ),
          //set to true to show as box or false to show as dash
          showFieldAsBox: true,
          //runs when a code is typed in
          onCodeChanged: (String code) {
            //handle validation or checks here
          },
          //runs when every textfield is filled
          onSubmit: (String verificationCode) {
            onPressed!(verificationCode);
          }, // end onSubmit
        ),
        const SizedBox(height: 50),
        CustomTextSignUpOrSignIn(
          textone: "otp3".tr,
          texttwo: "otp4".tr,
          onTap: () {},
        ),
        /*CustomButton(text: "ReSend".tr, isDiabled: false, onPressed: () {
            controller.goNextPage() ; 
          }),*/
      ]),
    );
  }
}
