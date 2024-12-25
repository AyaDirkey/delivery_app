import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword/verifycoderesetpassword_controller%20copy.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custome_verifypage.dart'; 
import 'package:get/get.dart';

class VerfiyCodeResetPassword extends StatelessWidget {
  const VerfiyCodeResetPassword({super.key}); 

  @override
  Widget build(BuildContext context) {
    Get.put(VerifyCodeResetPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container(
        color: AppColor.background,
        child: GetBuilder<VerifyCodeResetPasswordControllerImp>(
          builder: (controller) =>HandlingDataRequest(statusRequest: controller.statusRequest,
            widget: CustomeVerifypage(
              onPressed: (String verificationCode) {
                controller.goToResetPassword(verificationCode);
            }),
        )
            ),
      ));
    
  }
}