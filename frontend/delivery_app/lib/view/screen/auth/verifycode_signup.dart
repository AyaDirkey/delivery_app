import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/verifycodeSignup_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custome_verifypage.dart'; 
import 'package:get/get.dart';

class VerfiyCodeSignUp extends StatelessWidget {
  const VerfiyCodeSignUp({super.key}); 

  @override
  Widget build(BuildContext context) {
    Get.put(VerifyCodeControllerSignupImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container(
        color: AppColor.black,
        child: GetBuilder<VerifyCodeControllerSignupImp>(
          builder: (controller) =>HandlingDataRequest(statusRequest: controller.statusRequest,
            widget:CustomeVerifypage(
        onPressed: (String verificationCode) {
          controller.goToSuccessSignUp(verificationCode);
        },)
    ))));
    
  }
}