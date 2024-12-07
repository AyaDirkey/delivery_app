import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword/success_resetpassword_controller.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custome_successpage.dart';
import 'package:get/get.dart';

class SuccessResetPassword extends StatelessWidget {
  const SuccessResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessResetPasswordControllerImp controller =
      Get.put(SuccessResetPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: CustomeSuccesspage(
        textone: "forgotpass7".tr,
        texttwo: "successpage1".tr,
        onPressed: (){
          controller.goToLogin();
        },),
    );
  }
}
