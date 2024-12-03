import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/success_signup_controller.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custome_successpage.dart';
import 'package:get/get.dart';

class SuccessSignup extends StatelessWidget {
  const SuccessSignup({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessSignupControllerImp controller =
      Get.put(SuccessSignupControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: CustomeSuccesspage(
        textone: "Your account has been successfully been created".tr,
        texttwo: "You are ready to go".tr,
        onPressed: (){
          controller.goToHomePage();
        },),
    );
  }
}
